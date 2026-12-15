Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B697A606A31D
	for <buildroot@archiver.kernel.org>; Tue, 15 Dec 2026 09:21:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=lnZNmZcm
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id DE01E80D0F;
	Tue, 15 Dec 2026 09:21:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AC9NShBfnuGo; Tue, 15 Dec 2026 09:21:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B3CC980C9C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797326488;
	b=N1s82GVnYhiUKoEoIPJmZDg2alvBknG8mtcb6zMydKQ9PM9RsDWuZ6rj87h+m0MmnGNU
	 Mu9i9zsGFb3nCxHsMmlfVBOL7fvrkYxlB9xslVKRcbM1+LowATGLxi63VaG9Cn7UKLgkt
	 0G4wLYRSspOEJ7CDsq8uY2rMEmHEG3vbobPqdt69uM3CPRs+MckJ8MVE+boY4Vv+CUY9w
	 /BIHBxykSWFKBtm88D3J2uNtr/MIUlFJqlZzRvqcg2zrNZn1Fb3ddZo6K0xW8iaPLkUf2
	 Wl3Cw52PJ2ftZ7HlnYE3OV5gbgON8bax+K/VVTo+kyWlRffzQHLHVsK5GWSXQY28STg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797326488;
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
	bh=TI23ajyFYKqATalK1qMmrH1aNSt5EVc1HDDTJRrEHP4=;
	b=OiyupgPRnkd8GsPk+HsaL0toB0/6fHREFCoRAVjD3tWxMeT4nce72l6SwAfG6YfF8lZe
	 VPE/sQQuY5i5UGbqHdjE1mNI0cqZrBYizonATAvLel2oZnwVAYKZlEMc7X+T8vFaGMdgn
	 ZIAddZtz13ojll5EZ6LRSBJATZLZKTVxns+AuH1jpIFtvds4Zx91Y8dqGXdCpiYWwb/pq
	 i6Rftb+05JbZBGqm+gApwBxvUfdc7orSm0O9StEZwXZkog/oYoqUr99KixjCJCSjGbY0c
	 pRHuT1yB+8lAHLJfeP0GBcG50AgbiP8cf/uYncwzi/FbnR/wIno6QzatPIPSEukxjzA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797326488;
	bh=TI23ajyFYKqATalK1qMmrH1aNSt5EVc1HDDTJRrEHP4=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=lnZNmZcmvceCUI+NZ2R8BO1cZly+5IXEx8Muuy/+9dPQKHUZkSAa+anMq70FdSe6j
	 kZE37AMPBQw1N6Li5QcnC7rkwL2mbFZ4BpBMbe0fFohKR/rxxL03TShbeZWoTMcwuO
	 I4wYvBg8WTOogDVVMFPTx7w4hZWa1P2wOh5/eJruDGFqZUbp0mR/tZsMDWNYMAfBDq
	 DBHt8uBjFGEGuwnSyo7RwXIjVHKePH1xoU4YkMOeLwiBXVwyCJTDyyDs15wUmNHaZL
	 PQbm/zZiEA5bGi1OSsOmT682nDMAVSwhNilJlADDCfe2HaFgCK1JVsBJ+wlJfBPC8i
	 Rey5nzBxMlW1g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B3CC980C9C;
	Tue, 15 Dec 2026 09:21:28 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id AF7D425C
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 09:21:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 93E7B6079F
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 09:21:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xaIQT-JltBWN for <buildroot@buildroot.org>;
 Tue, 15 Dec 2026 09:21:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B15A1606F6
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c10c::1;
 helo=sa9pr02cu001.outbound.protection.outlook.com;
 envelope-from=neal.frager@amd.com; receiver=<UNKNOWN> 
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazlp170130001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c10c::1])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B15A1606F6
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 09:21:24 +0000 (UTC)
Received: from MN2PR13CA0013.namprd13.prod.outlook.com (2603:10b6:208:160::19)
 by PH7PR12MB5784.namprd12.prod.outlook.com (2603:10b6:510:1d3::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Tue, 15 Dec
 2026 09:21:13 +0000
Received: from IA0PEPF0000003C.namprd03.prod.outlook.com
 (2603:10b6:208:160:cafe::aa) by MN2PR13CA0013.outlook.office365.com
 (2603:10b6:208:160::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.2 via Frontend Transport; Tue, 15
 Dec 2026 09:21:12 +0000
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
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 09:21:12 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 03:21:12 -0600
Received: from xirengwts09.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 15 Dec 2026 03:21:11 -0600
To: <buildroot@buildroot.org>
Date: Tue, 15 Dec 2026 09:21:06 +0000
Message-ID: <20261215092107.1194159-2-neal.frager@amd.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261215092107.1194159-1-neal.frager@amd.com>
References: <20261215092107.1194159-1-neal.frager@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PEPF0000003C:EE_|PH7PR12MB5784:EE_
X-MS-Office365-Filtering-Correlation-Id: a8b75fe6-cc40-439f-e012-08df5a8cc34a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|23010399003|1800799024|11063799006|261009223027099003|6133799003|261021121427099003|22082099003|18002099003|56012099006|261102123227099003|261022075727099003|261026121527099003|261022115727099003|10067099003|41080700001;
X-Microsoft-Antispam-Message-Info: hkq4K01sHNUcFPMkwjXnVY1md2pnEiPv+1r8HRicJVnmpi0QII66MgqLgZw9PRYXrnj7g3nFE48uCPuaKc/G44LLouZIf3HHYE9kIY8QKo3yJpMZSSC+GO27qxZBJEtqKllPiGjt80EKbr8C1J0qSfd6ulP/OERsgne5sSm2ztUDSSRee41iB0Fzsl1N0+Hj7j4Afa/gI4rwWiV0fa4toomvaL/hmqgM3ljxMTx1woZnLYoiOLzjRuLtT7MYzvmFtQkmeb/UI6LKpJwlifLb5T6AvJEyjtqSW2ah5DH3mib+Tss9kDM2GRIzPP4h4X7O3oqgUYkz082VDLifkYmfzwYCx43r2ruMqPgTo+ucX31Xd2wybDs9mxxXO3pad5ed99XX6YsWgMJPHDcGU1A7g3mlF4FaA8FRejdT91mImrp7ZDnfdWa2/mnT3hmGnszi2bQ0mxAcz7ySFHOMvyHws+ejkLcfuX5tIt7pRuGGwtccQEG89gnqEnrTKnGQoa8dpFpiUlby3unatoyxJx17wpAG7Od/tR2FIU3/+ksaFUWTPxZqLpX6IbCE23T6cCUTxQBaG+mWaR1Zz8vRfBb2rKTa2/W7HhLASBmWfTLeVPw3mRB1ia8wK5VecGj+P/XNc0j6Uh34fJb1s1pyN6YPNWeM4jKVK49NOyoZcHgr6Zy2nk82Dj4w77oXb2CGpKOz3E4qWdACzJ9mGCC9lVVkctVyOVImOtH1KL4MDtLg9TiUMz76jw7/NmmNyeO51gHvxc9+hUFqoFI9W+AhpkydfA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(261009223027099003)(6133799003)(261021121427099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261022075727099003)(261026121527099003)(261022115727099003)(10067099003)(41080700001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 2k92xWu47Wmt4oqmD9mxzVepV4hV3SislnQgxexoeEhluZ6elg7uRGEmH98kKlLMjGHQpUZLOyR5zna9qSR2oBl7pYiMitSq6vufQbXAIiWbospJUJnssFN4CbY1YSCzdKvPxTLRt4TgJs0Hgy71taLkfZebE/Rh03qet+y4D4xBtGIqh+SwB7fWmag03V/dkl/pSTYzGLLEbDWkqlM5MO1+3kFZrJFtP/cOBpmYs9fYT4sB5sRIg9ip833pVvzNpm4HcogssNsyi1Q2U39g7C65y+9gg+VVkDG7HObUC5VHBvqRtgdRdXZ/1qE1gdjL9wTxBGvXOx3IYEqtUMhdx4cQkK3Gu80aC5mMqZyduA7qn0xN4x9Jmv8FbWnF4h6MAll4n/IlJT7Ji3MaJsT6Mn7HUbp0XknptT04tcztZPQPrKDcZA1LvtpD1L2elqPJ
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 09:21:12.7837 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a8b75fe6-cc40-439f-e012-08df5a8cc34a
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: IA0PEPF0000003C.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB5784
Subject: [Buildroot] [PATCH v2 2/3] configs/versal2_vek385_defconfig: add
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add xilinx-scmi-server package to the versal2_vek385_defconfig.

Signed-off-by: Neal Frager <neal.frager@amd.com>
---
V1->V2:
- no changes
---
 configs/versal2_vek385_defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/configs/versal2_vek385_defconfig b/configs/versal2_vek385_defconfig
index 3cb8868045..32885bd316 100644
--- a/configs/versal2_vek385_defconfig
+++ b/configs/versal2_vek385_defconfig
@@ -48,6 +48,7 @@ BR2_TARGET_XILINX_EMBEDDEDSW=y
 BR2_TARGET_XILINX_EMBEDDEDSW_VERSAL2_ASUFW=y
 BR2_TARGET_XILINX_EMBEDDEDSW_VERSAL2_PLM=y
 BR2_TARGET_XILINX_PREBUILT=y
+BR2_TARGET_XILINX_SCMI_SERVER=y
 BR2_PACKAGE_HOST_BOOTGEN=y
 BR2_PACKAGE_HOST_DOSFSTOOLS=y
 BR2_PACKAGE_HOST_GENIMAGE=y
-- 
2.25.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
