SELECT 
`sgl_publicpublic.reference_dates`.date AS date,
COALESCE(`sgl_publicpublic.stores`.alternative_name, `sgl_publicpublic.stores`.name) AS store,
aj.type AS revisi,
aj.reason AS reason,
rm.name AS item,
uom.code AS uom,
it.quantity AS hasil_revisi,
it.previous_quantity AS qty_awal,
aj.status AS status, 
aj.reject_reason AS reject_reason

FROM `sgl_publicpublic.stock_adjustments` aj 
LEFT JOIN `sgl_publicpublic.stock_adjustment_items` it ON it.stock_adjustment_id = aj.id
LEFT JOIN `sgl_publicpublic.reference_dates` ON `sgl_publicpublic.reference_dates`.date = aj.input_date
LEFT JOIN `sgl_publicpublic.stores` ON `sgl_publicpublic.stores`.id = aj.store_id 
LEFT JOIN `sgl_publicpublic.raw_materials` rm ON rm.id = it.raw_material_id
LEFT JOIN `sgl_publicpublic.uoms` uom ON uom.id = rm.uom_id
WHERE {{current_date}}
    AND aj.deleted_at IS NULL 
    AND it.deleted_at IS NULL 
