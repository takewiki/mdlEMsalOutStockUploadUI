#' 应收单数据上传生成生成器界面
#'
#' @param colTitles  主页标题
#' @param widthRates 左右比例
#' @param func_left 左函数
#' @param func_right 右函数
#' @param tabTitle 标题
#' @param func_bottom  下面一栏
#'
#' @return 返回值
#' @import tsui
#' @export
#'
#' @examples
#' arReceivableUI()
arReceivableUI <- function(tabTitle ='应收单数据上传',
                            colTitles =c('操作区域','操作区域','显示区域'),
                            widthRates =c(6,6,12),
                            func_left = arReceivableUI_left,
                            func_right =arReceivableUI_right,
                            func_bottom = arReceivableUI_bottom
) {

  #三栏式设置，可以复制
  res = tsui::uiGen3(tabTitle = tabTitle,colTitles =colTitles,widthRates = widthRates,func_left = func_left,func_right = func_right,func_bottom = func_bottom )
  return(res)

}





#' 请输入文件
#'
#' @return 返回值
#' @export
#'
#' @examples
#' arReceivableUI_left()
arReceivableUI_left <- function() {


  res <- tagList(

    tsui::uiTemplate(templateName = '应收单上传模板'),

    tsui::mdl_file(id = 'files_arReceivable',label = '上传文件',fileType = '.xlsx'),

    shiny::actionButton('btn_arReceivable_upload','上传文件'),
    shiny::actionButton('btn_arReceivable_sync','回传到ERP'),




  )
  return(res)

}


#' 生成区域
#'
#' @return 返回值
#' @export
#'
#' @examples
#' arReceivableUI_bottom()
arReceivableUI_right <- function() {
  res <- tagList(


    tsui::mdl_dateRange(id = 'text_date_arReceivable_FDate',label = '日期范围'),


    tsui::mdl_text2(id = 'text_arReceivable_FBillNo',label = '单据编号',value = ''),

    shiny::actionButton('btn_arReceivable_view','查询'),
    tsui::mdl_download_button(id ='dl_arReceivable',label = '下载')





  )
  return(res)

}


#' 生成区域
#'
#' @return 返回值
#' @export
#'
#' @examples
#' arReceivableUI_bottom()
arReceivableUI_bottom <- function() {
  res <- tagList(
    tsui::uiScrollX(tsui::mdl_dataTable(id = 'arReceivable_resultView',label ='结果显示' ))

  )
  return(res)

}
