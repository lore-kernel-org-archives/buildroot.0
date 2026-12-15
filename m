Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 156E1606A322
	for <buildroot@archiver.kernel.org>; Tue, 15 Dec 2026 09:21:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=h/xem35T
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id CFCE66089A;
	Tue, 15 Dec 2026 09:21:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8nT6vFwWmgh6; Tue, 15 Dec 2026 09:21:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org F18EA607F2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797326484;
	b=SMSgHkRyMSKHwkK+6O7uhYRDhh32LmMy34gyg/Wr3B8cWURiaNO+rFb1YhwapYh06RdS
	 NByv2ZqHFfAGvuCJmStZsZl3XWPnxhth7nXnr8UANLXA0njOrzaJ3+9+ALRPsGQerL+z1
	 gwVuQu6UhCJ/c39N43ziBSnSugNPC1QCrebhQZ4Lq0arXlXinJUd5Vd8RDe3f/bqX09u9
	 Mcvrz3wxpUwZtKLROnZ4MhSiaBcAQ1LbLrxr+QDtApr5TBwAxrHC8ZN/4nZbYYL8aq/L2
	 ZbE2Cz3pZFDPd9IATVmDn6cSWIN856c5VK9TISmp/oGvGPbpr2iX/5Fbz3I+s//DXiQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797326484;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:X-MS-Exchange-Authentication-Results:Received-SPF:Received:
	 Received:Received:To:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=21u2dseK6s2iY5CLZ3x8awnOqi78kyHzfdUwdI5+6I8=;
	b=nh7j0awJWqyN5h/5jptKYCuIJ6q9C0E+xGicGZultTzW/oK14VGnuoaiWKaPImcOzN1G
	 eytW58HdmaPYcKjyDDk0DDocv5mYXSwYtPqOLkZbMF8WvKmb0P6w0+R/fRz1JIWTRUoa0
	 rf0fQeCYuO5P7S3ImgH5xZTAkoOObCqpxh9M42WUXQzupJ3/kfR8YyphOOSloEf4P7vDd
	 ofvtcoORFjAEMRIrfKQkp7AmINr2jqaPh8EwIUhVTiYAVRfh2frBCYgDu78IOjC79fIqE
	 ekgYA57p96LCatxwGMqZjQ9tlvoIKeGLcNu5lGC/TsY/ly53nNs4Wd+UbpEZezRse+A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797326484;
	bh=21u2dseK6s2iY5CLZ3x8awnOqi78kyHzfdUwdI5+6I8=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=h/xem35TWhnq2CDZ6nfBs3UK+2Dnubt/g4p3ZizRL4HS+CtnKxnLeMiw7IzWl5KjG
	 RZR2jCvao55j956qadXsCDmyLlQ/DKJWKqI9Btrw3Y4eqdvC+Z0HW0FGnGmtjcRDhd
	 t4k8zkgiEeCyOkCu/9Kkqyk2HY0KrrmLSjIAQkHV5AArpbpBZh+J6Mt826yJJxnBos
	 DuFN7cSzLFmApbPZKnUxvcvbnIr92ASbgSqKF/DNMfRABbvBVOMWmaEiO4WsY59flV
	 a9unUWNtRNCDp0Is9+UT+i3DL+J3ddXFeDQLbaSDB196NOZ3eqtjLCBjijcQyTwvWj
	 +PPITj2RJ0ZZQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id F18EA607F2;
	Tue, 15 Dec 2026 09:21:23 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id CC8A425C
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 09:21:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id BE0F740652
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 09:21:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id F5xmWOr2cKUj for <buildroot@buildroot.org>;
 Tue, 15 Dec 2026 09:21:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B822A40586
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c107::9;
 helo=ph7pr06cu001.outbound.protection.outlook.com;
 envelope-from=neal.frager@amd.com; receiver=<UNKNOWN> 
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azlp170100009.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c107::9])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B822A40586
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 09:21:19 +0000 (UTC)
Received: from MN2PR13CA0011.namprd13.prod.outlook.com (2603:10b6:208:160::43)
 by SN7PR12MB6815.namprd12.prod.outlook.com (2603:10b6:806:265::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Tue, 15 Dec
 2026 09:21:15 +0000
Received: from IA0PEPF0000003C.namprd03.prod.outlook.com
 (2603:10b6:208:160:cafe::94) by MN2PR13CA0011.outlook.office365.com
 (2603:10b6:208:160::43) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.4 via Frontend Transport; Tue, 15
 Dec 2026 09:21:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 IA0PEPF0000003C.mail.protection.outlook.com (10.167.249.73) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 09:21:14 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 03:21:14 -0600
Received: from xirengwts09.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 15 Dec 2026 03:21:13 -0600
To: <buildroot@buildroot.org>
Date: Tue, 15 Dec 2026 09:21:07 +0000
Message-ID: <20261215092107.1194159-3-neal.frager@amd.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261215092107.1194159-1-neal.frager@amd.com>
References: <20261215092107.1194159-1-neal.frager@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PEPF0000003C:EE_|SN7PR12MB6815:EE_
X-MS-Office365-Filtering-Correlation-Id: 5ef9e0b3-832c-4c55-d9cf-08df5a8cc484
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|11063799006|261021121427099003|261009223027099003|18002099003|22082099003|56012099006|261102123227099003|10067099003|41080700001;
X-Microsoft-Antispam-Message-Info: 0bxX4Rs9MBXH4X3/Up+fpj5CiF2PRt93pgC2cNdURMfadUDs62GjKkptGwog9arlN93qtbevWqObKFh9sOchfNx5+3KKdvw4vL22OJhui8zmQkSQImCGQb8P0HQQqlIEbYhBROAQcpbHx5aAXxuo+MgAReFMW8zakMEQkHTqhf6UhlKOqzvg40WFfLGNg1FJ+qmO+XgV4yPqDUdhcO5LE2vOsGabYCk+vNxtMdIyPC/19pcMuZIei4NJpb54XIPrSjFQFqWhzmSg1Y2mecg+LIXbu693Iv044ZqN4NOGnfjCP8x7FdnJ6M723+8z7ps+PZZf66V+bqr6z5SVwijw09gWCzQiImBoTKnl49ZahLNj4kaAahDzQtJEsQDdz8XgOrC2RzoM0OTrnhk+dtgAGvIfDM+NnuC2dWKQxtmSTrICrunWl6wTK9aGeRCdtnPw4wxpOD9h9P4sro5J8v3kuObDj5o5RyBIThSqQ6INKRFUBfvcXx2Pwxpe57k25fcvepwx2jCGfxLC+ZScKf22qluJQ/g369oWtIsyBZTbLbL5nN5JEhXuOTQflWNHQwe2l9iuNWAJaaK53lOIdd6uLlXI6B8Em8LgcYYMcgH4WF6Y1D8zmPrdJdKNLl1tN1D9dOmO/IZyrwESqENG1S2Vhu1O8/Nn/ZWEkSRiIPn8H5y+CdMr/1fGBW3zgkB5HyM8ZDFqJ8b35Qj4Zfb1P2xT0LwDwIppqINfPFLWQU4jvfM7JQ5MqtKeDJ1fTSB0yflxBwX94FXPOMhML1XLq/o82g==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(11063799006)(261021121427099003)(261009223027099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(10067099003)(41080700001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: jE5tPqb8il73aOOEyvmcj46jLWNzgfLse2I2XyXSNeZVLHwNPH+CdWl7kR6zjOOzP2PC534BQNSCS4HopGDyzvfm/52hRG2kMHkb1LIIfGNDtWHTLmqW3Q6uVDi6Bv/AFnMyAGHQxRbkq0pf7grc4cq4H1PM4YTKqKHfTxqC99yQq8p4oLaerYbA8OmEgU/Xm8WnexB59tp8HbOSY8Odt7l/zinTM9AaXkoFOKZqLd1sp9Ln2JgUAoj9SHpX6LQr5TptfKbWWDBr2mNKM2C4TsXsdZedPxaOzOcpou3U0vfG5/Trc77VI61lorlWb6qHXT6ikTprZoF1Ci2XxvsjBd771xpweoRNMRbCdbsTvYftQ/eDb+xleBtlsiz99C3aOuW9Hbq2FaChMG0PzNEFDaNU4vlOj2UMfChkPwE8k0UrEbzQSW1HqXjhvg880RPo
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 09:21:14.8514 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5ef9e0b3-832c-4c55-d9cf-08df5a8cc484
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: IA0PEPF0000003C.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB6815
Subject: [Buildroot] [PATCH v2 3/3] boot/arm-trusted-firmware: wire up
 xilinx-scmi-server package
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Neal Frager via buildroot <buildroot@buildroot.org>
Reply-To: Neal Frager <neal.frager@amd.com>
Cc: ibai.erkiaga-elorza@amd.com, luca.ceresoli@bootlin.com,
 Neal Frager <neal.frager@amd.com>, brandon.maier@collins.com, ju.o@free.fr,
 thomas.petazzoni@bootlin.com, arnout@rnout.be, romain.naour@smile.fr,
 michal.simek@amd.com, romain.naour@gmail.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Wire up the xilinx-scmi-server package so that it is included in the
arm-trusted-firmware build when the selected platform is a versal2 device.

Signed-off-by: Neal Frager <neal.frager@amd.com>
---
V1->V2:
- no changes
---
 boot/arm-trusted-firmware/arm-trusted-firmware.mk | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/boot/arm-trusted-firmware/arm-trusted-firmware.mk b/boot/arm-trusted-firmware/arm-trusted-firmware.mk
index 2aaa7e3d19..e3384ffde3 100644
--- a/boot/arm-trusted-firmware/arm-trusted-firmware.mk
+++ b/boot/arm-trusted-firmware/arm-trusted-firmware.mk
@@ -71,6 +71,11 @@ ARM_TRUSTED_FIRMWARE_MAKE_OPTS += \
 	HOSTLD="$(HOSTCC)" \
 	HOSTLDFLAGS="$(HOST_LDFLAGS)"
 
+ifeq ($(ARM_TRUSTED_FIRMWARE_PLATFORM),versal2)
+ARM_TRUSTED_FIRMWARE_DEPENDENCIES += xilinx-scmi-server
+ARM_TRUSTED_FIRMWARE_MAKE_OPTS += CUSTOM_PKG_PATH="$(XILINX_SCMI_SERVER_DIR)"
+endif
+
 ifeq ($(BR2_TARGET_ARM_TRUSTED_FIRMWARE_SSP),y)
 ARM_TRUSTED_FIRMWARE_MAKE_OPTS += \
 	ENABLE_STACK_PROTECTOR=$(call qstrip,$(BR2_TARGET_ARM_TRUSTED_FIRMWARE_SSP_LEVEL))
-- 
2.25.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
