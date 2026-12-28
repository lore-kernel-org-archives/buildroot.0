Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6EBF606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 09:45:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=YSVzk+Fz;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=pFKHsu28
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9E54380B8B;
	Mon, 28 Dec 2026 09:45:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Q7GlFOg8FhAg; Mon, 28 Dec 2026 09:45:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 2CB4880B78
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798451138;
	b=KdRE2TGP+/8yDoQzop7CR88lrFXrNHxD6gOfAmFiwxlGAxH1SGBlyarRhrRFaZh30FKB
	 1aLUBBkcl2SnOXZFM3YLL76RRfGj/m5wNRfr8v4YHZ9pXWx0tGij+5QYNJJ6kD0vbGCCs
	 pQV9wakZJ+M22DvFEt/zrooxaaFynL9+BQcrbs3WKoHaJfhUYYlWkfMITQIbq/mfjFo3g
	 J+fvhKp3pi3wgf1JOqnqjePR/90mz2vAAOnj7nigb70uluWILAONsAmVU15E3xkURvw7A
	 vXlrdotsp3eo7lP2IP0Ln11Zz5MQbDgAeftJoSpHhkFL7oYQ/S2n0iS7l4Uzxh8E2dg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798451138;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:Received:Received:Received:
	 MIME-Version:From:To:CC:In-Reply-To:References:Date:Message-ID:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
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
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=iFqu64O/yJwFbeusOhD2XH4t9qJ+qzReW10ojnPMZBk=;
	b=Mc30WXN9qEA6CowWRyP0+M4Xfy4sug+GgwjL8pqEUeO7nQowPEGjsGr9mou7HZ+9X0NM
	 GtYC/Hw/6ezQLIpUHtsEoiQyVDLg6ipq5MbMJMK1IaaIqQraCRyeBT+ie2p7ZznLVL5T0
	 XtIhVFG+5qWwEs6tSbazj/wGJbsBNDegWCCbj3RKoFvVVCoaFzXHqp12bKioyr4WtYCCM
	 2veT+oXjmAPcdwbbH0GjyQ6dsKX4XMHhXqm/AUFwq758Zo2tgPKSOJcG3GRhBofIti+uL
	 Ud/C9eqEpU3OkHZwRzp3szEtUjwYGkaJ4aW1cFxeNX8DY1dyysteDbdCBU6QXtFUdjw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798451138;
	bh=iFqu64O/yJwFbeusOhD2XH4t9qJ+qzReW10ojnPMZBk=;
	h=From:To:CC:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YSVzk+Fzpipax38v1Q9Fh2iXys0Y4Q5HJqwjfec3kAzA3d9et+cNjvnKxmhKXwqUx
	 uxedO7u3/5gtsad0H3CB9Gk+rsGiFD7b1qQe6mQQ3kEtkOpOujoZW+QtT4KIA7u7cx
	 VKaX5gbvcwLVw7YH57umn1YwT3a2piInHpWFH7hcck/It8N5NWyXGw3FNR1xcM4ABb
	 3E64KYAjeEhlNNFE1mCwKDWGTa+8qgmZqtVlVIDBk2Peu6UpjLKDZOjYoEKyxbt6Cx
	 SHPXhqSffoTzLUCWfMoSvVSHwhAL/KxvbIUtHC6auc0F5rIsCbxRaVA8kJ3kwSfFlQ
	 71xFGJcfLQFwg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2CB4880B78;
	Mon, 28 Dec 2026 09:45:38 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 11C2E2A8
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:45:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0EF5340093
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:45:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 08Pzsib7EfZa for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 09:45:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 11E7F4008D
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20f::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20f::7;
 helo=osppr02cu001.outbound.protection.outlook.com;
 envelope-from=kanak.shilledar@axis.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256
 header.s=selector1 header.b=pFKHsu28
Received: from OSPPR02CU001.outbound.protection.outlook.com
 (mail-norwayeastazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20f::7])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 11E7F4008D
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:45:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=G3XPkVHu7B2sBNrEC+WGH0aqyvLQENca2p1wafbBGyI=;
 b=pFKHsu28UDPGS0DTXmOr255zbIYgf1Iz8EI8NUcFIM6kI+YwGGJvFJMEh3g9UN8rfu6Prt4nRQMr+Bh7q94vknwJT8rzeJxzSc6/iY5xFcDwGxKHegtbymmuyrt0ao0HdOQ9zLpZfdM7l7XQSMSTKdVW/pU8xhI9SWkOgrkKpd4=
Received: from WA0P291CA0004.POLP291.PROD.OUTLOOK.COM (2603:10a6:1d0:1::14) by
 DU5PR02MB10678.eurprd02.prod.outlook.com (2603:10a6:10:523::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 09:45:27 +0000
Received: from WA1PEPF000099D3.eurprd04.prod.outlook.com
 (2603:10a6:1d0:1:cafe::4) by WA0P291CA0004.outlook.office365.com
 (2603:10a6:1d0:1::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 09:45:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 195.60.68.100) smtp.mailfrom=axis.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=axis.com;
Received-SPF: Pass (protection.outlook.com: domain of axis.com designates
 195.60.68.100 as permitted sender) receiver=protection.outlook.com;
 client-ip=195.60.68.100; helo=mail.axis.com; pr=C
Received: from mail.axis.com (195.60.68.100) by
 WA1PEPF000099D3.mail.protection.outlook.com (10.167.242.27) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 09:45:27 +0000
Received: from se-mail10w.axis.com (10.20.40.10) by se-mail10w.axis.com
 (10.20.40.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Mon, 28 Dec
 2026 10:45:27 +0100
Received: from se-intmail01x.se.axis.com (10.4.0.28) by se-mail10w.axis.com
 (10.20.40.10) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Mon, 28 Dec 2026 10:45:27 +0100
Received: from pc66231-2602.sto.se.axis.com (pc66231-2602.sto.se.axis.com
 [10.133.4.42])
 by se-intmail01x.se.axis.com (Postfix) with ESMTP id 32DE59D6;
 Mon, 28 Dec 2026 10:45:27 +0100 (CET)
Received: by pc66231-2602.sto.se.axis.com (Postfix, from userid 21940)
 id 1E6DE305D283; Mon, 28 Dec 2026 10:45:27 +0100 (CET)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Kanak Shilledar <kanak.shilledar@axis.com>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
CC: <buildroot@buildroot.org>, Sergey Matyukevich <geomatsi@gmail.com>,
 Lubomir Rintel <lkundrak@v3.sk>, Julien Olivain <ju.o@free.fr>, "Kanak
 Shilledar" <kanakshilledar@gmail.com>, Jan Kraval <jan.kraval@gmail.com>,
 Kanak Shilledar <kanak.shilledar@axis.com>, Damien Le Moal
 <dlemoal@kernel.org>, Michel Stempin <michel.stempin@wanadoo.fr>, Jagan Teki
 <jagan@amarulasolutions.com>, Thomas Petazzoni
 <thomas.petazzoni@bootlin.com>, Giulio Benetti
 <giulio.benetti@benettiengineering.com>, Fabio Estevam <festevam@gmail.com>,
 Bert Outtier <outtierbert@gmail.com>
In-Reply-To: <20261226182332.679010-15-angelo.compagnucci@gmail.com>
References: <20261226182332.679010-1-angelo.compagnucci@gmail.com>
 <20261226182332.679010-15-angelo.compagnucci@gmail.com>
Date: Mon, 28 Dec 2026 10:44:50 +0100
Message-ID: <179845109047.2639546.11266102765003630745.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=414; i=kanaks@axis.com;
 h=from:subject:message-id; bh=ERvsT8Ne5MFetTOL9m8rhB0GrmZKkqXwEzJh2WZwyvw=;
 b=owGbwMvMwCV2JPnG7+2HZqUznlZLYsg20p+6j2/eK79J7kv372A9LFFreMh6YaTFdY1c/smGf
 yfUWj4N6ZjIwiDGxWAppshyzmh79P7kf7pzpJ0uwcxhZQIZIi3SwAAELAx8uYl5pUY6Rnqm2oZ6
 hkCGjhEDF6cATPVjfUaGE285J3ve5/cuZlTZEv2mziBzoe4KvWutc8/MFZm7ZvrFyYwMr759Dfy
 dpr6Oy4vz0pPZBQ+urny6d96TKULvt/x9aqIUzAUA
X-Developer-Key: i=kanaks@axis.com; a=openpgp;
 fpr=CDB0F1C8EAD5B522C7B3A77928221FF065DB55F9
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: WA1PEPF000099D3:EE_|DU5PR02MB10678:EE_
X-MS-Office365-Filtering-Correlation-Id: 67fbe1e7-9021-459e-81f6-08df64c74dd6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|376014|7416014|23010399003|261223233116899003|82310400026|1800799024|22082099003|18002099003|10067099003|261026121527099003|261026140227099003|261022105027099003|261028144727099003|11063799006|4143699003|56012099006|41080700001;
X-Microsoft-Antispam-Message-Info: d71ar/D3I+QS+tOzCQBbKMFSk8Lx8DrcpKzqNEdAPVkREXJH9u2/4LdnxtMG3hELmXCBL/VBFTCCsOhWppo2131wWr1JZ+Tu+hOSr3VE8fSvQCe24I49B1mttrozXYYQIIIlNSAsMQTLKF/fFVDzq/frt51aMyoTwB1qkp/S0mt0UyZZ0AcAdwffeFPA8evY+UV/G5iVvtIkOa/69v5/0AOrUOmOijm76HB8Dqx7KMCKsgVdjEibuy+9rk8eo6nc5sPnNDvxfN4dqGG47Je5pW2yWrlBVqCbtyCwjt3beXcKlx8QBupWrmHTasWDIZ/53T8+bCNKse3KvQss5NN1gFPxm8eSrTy6HDh41mti3b/3mlGqBUBrn8XD9e5SJAY9R+ZCDUYKopnMbfVbpEmw25mf/cVQeLofLDL1axOLeWSxarh9mcM9RXAL92f3t0WOg3/5S/G+RRYJJ3Xhz1W7sqHm1GG1/tav8NtH9AisKjzXTCgoxkoa+Pqm0UMhSlnz3SG8dbXA51GYkmZ3SZEemsiW/c47T8Nd3t2vaJFR0k7+y+63aXsWPosg6kK8FDGR3ZQuQePfCB7IYWeB3XgxDDGelOTFKh93uH9vfyvRk7CrCfbRsz8MlxE6pIkLbUzI0ZMDi/GLjahvz78ma0AQdntxEYeuqtbbJiYZp6DEMakIVvOhk94t8T87fOFhjpn1fXzZG9ijOSCnjwsNt+zXX/QYkvy0Jr2m/cRZ27ChMtDFHXtXCReDtxak2DScVIe4
X-Forefront-Antispam-Report: CIP:195.60.68.100; CTRY:SE; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.axis.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(376014)(7416014)(23010399003)(261223233116899003)(82310400026)(1800799024)(22082099003)(18002099003)(10067099003)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(11063799006)(4143699003)(56012099006)(41080700001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: qYYVLgsUVsful9xAxl+SXSZJOyostWsV0kWb2zdUvIU7MlQ24iiSfsZzSm4xDMdVFrL4YyWTDtgxnPN/7GjxRTMmoipYP6hnYDrDPVRntKkYnJMzprndPn64mZxcqs+M/uJXsBfbwMgD9BlP9HSp2u9tOK72QIqXT+nTJ+fi73VBALG8/rbCCW0y+7kKi97/y5vIVH9HomLrnapvDxXwkzMpSaqftOhXMjfB2q3w6hePmb9Ckdq84HnEm7yIDlHiskWvKSR2ZR9Phoy5QXOBA9A8NTezyJlVd/yjbxCHroozgqjzaJGHf9ucklIkzR4manx3shvOOa211ZrgdP8YUKyoCJ4bcbL54z7l6RF6pQfFu8KSW3Qy/1K4+C/xov1XGPSSAJWBIaziy+lK9TusKiHJsIJQ+X7vHqHrCppgHgipkKrAtm59aWabDgLY5HsW
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 09:45:27.6585 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 67fbe1e7-9021-459e-81f6-08df64c74dd6
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=78703d3c-b907-432f-b066-88f7af9ca3af; Ip=[195.60.68.100];
 Helo=[mail.axis.com]
X-MS-Exchange-CrossTenant-AuthSource: WA1PEPF000099D3.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU5PR02MB10678
Subject: Re: [Buildroot] [PATCH v2 15/19] configs/sipeed_licheepi_4a: fix
 OpenSBI with gcc 15
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 26 Dec 2026 19:23:28 +0100, Angelo Compagnucci <angelo.compagnucci@gmail.com> wrote:
> The defconfig uses gcc 15, where C23 is the default. The vendor OpenSBI
> defines its own bool type, which is an error with C23.
> 
> Backport the upstream patch that sets the C standard to gnu11.
> 
> Fixes:
> 
> [...]

Tested-by: Kanak Shilledar <kanaks@axis.com>

-- 
Kanak Shilledar <kanaks@axis.com>
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
