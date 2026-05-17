subjectWithoutApoeDelete.m：根据ptid删除没有apoe数据的被试文件夹
Nifti4Dto3D_n.m：spm中batch中的4Dto3D输出出来的脚本，用for循环实现批量转换，n对应从adni中下载下来的文件夹不同的编号
save_00001.m：保存数据集中以“00001”结尾的文件
AtlasBasedSpatialNormalizationMethod.m：Altas based 源码
delete_aj_00001：删除后缀是a_00001.nii的文件
ptid_dateExtra.m：根据SNBPI提取出的suvr文件中第一列，提取出各行对应的ptid和扫描时间，并至于第一、二列
diagnosis_selected.m：将不同被试suvr数据按照不同诊断结果分类存储在不同的csv文件中
PETindividualNetwork.m：输入不同脑区的suvr值得到他们之间的脑网络连接关系
MultiVisitorsClassify.m：将受试者随访数据分别存储到csv文件中，文件名用ptid来命名
apoE4_classified.m：将输入文件的各行被试对应的apoe4基因个数输出到文件中
PETindividualNetworkApoe.m：计算apoe4个数相同的三种病程人群的脑网络
SpssDemo2ApoeMMSE.m：将PTID、scandate、诊断结果、性别、年龄、apoe4个数和MMSE评分等数据整合到一个csv文件中
SpssDemo2ApoeMMSE.m：把被试的scandate、ptid、diagnosis、age、gender、apoe4数量和mmse汇总到一起，方便spss中进行非参数检验
AverageNetworks.m：计算各类群体的平均脑网络
NetworkStatistic.m：对不同群体的脑网络矩阵进行统计分析生成新的相关矩阵
Eg_mean_Halfstd.m：不同群体（病程、apoe4个数交叉分类）全局效率数据均值曲线图，横坐标是稀疏度阈值，曲线周围阴影是标准差
FollowingDataProcess.m：将491个随访数据中病程有进展的89个筛出来，并计算脑网络，存储在suvr下的文件夹‘DifferDiagNetwork’中，不同个体存储在名为“ptid,'_', apoe4”的文件夹里，不同时间点的脑网络存储在名为“ptid , '_', apoe4, '-' , scandate_clean ,'_', diag, '_',num, '.csv'”的csv文件中
HighZvalueRegionFinding.m：找到AD和CN两种人群脑网络之间的显著性差异矩阵中z值（越大，显著性越大）居于前250（共有4005个z值）的元素涉及到的脑区，共有29对+6个单侧
TargetRegionSumLR.m：将table1中列出的脑区，作为table2的目标变量，将这些变量按顺序每两列求算数平均，得到新的table，用于目标脑区筛选和左右脑合并
NodeCorrEdge.m：使BrainNetViewer中AAL的node模板和本研究中脑区顺序和个数一致，且提取出右半脑的节点
MultiVisitorscalcu.m:将基础统计数据进行下述操作——在最后两列添加随访次数和是否恶化（恶化：1，无：0）
RandomForest.R：用随机森林进行训练的代码
suvrWithDeclinedinfo.m：根据诊断结果相较于基线是否更大来判断此时患者是否恶化的代码，作用：在RFspss9demo30regionDecline.xlsx数据后加上并且相对极限是否恶化的变量
rankRFspss.m：根据ptidSPSSFullDecline_unique.csv中的ptid和scandate顺序对RandomForestData_unique.xlsx进行重新排序的代码
HaveDeclinedORnotANDbalanced.m：代码有两个功能①判断数据行所处状态是恶化前还是后；②针对各ptid，平衡各id内新变量中的0和1的数量
TvalueHaveAndNotTtestLower005.m：找到'PvalueHaveAndNotTtest.csv'中p值小于0.05的单元，用蓝色方格画出来，否则用白色方格表示