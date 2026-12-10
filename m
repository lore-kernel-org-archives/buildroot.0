Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94653606A686
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 11:53:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=UaxaiPiF;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=mUIbYXJ1
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6BAE381F26;
	Thu, 10 Dec 2026 11:53:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 77jhCLVQb04C; Thu, 10 Dec 2026 11:53:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 86D0F81E85
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796903603;
	b=F1NkN6kE9lzTv0n7ksA6K2F3LzAZkwrWtAsAU8AQ0HbLwJ9P9UZ2HewvoDY0oMP0JZc4
	 lwRqNtHpFeabRrNIeq5onDLYDzs957K1zKXlveihgk9aIEqlVF7py2PvpwKQwKshWiZRx
	 jUgd0nEj5P0q3SjMrDT6VrfOZk5ovn1Jl9lvkoIxreNPia9QR+whYZV2y4n/NlT5IzIBQ
	 QlICEv6Rp/T/gCZvMKzd1qwthVzTytRoClVatiWVf/jchsD3jnhtjZiIC1+XbUkJ4Zk+m
	 wI9nug3864yq5TCgobxZZ28ew0met1SgCltiLXhZbb42HtIDDeZVTselmNxuO9467jQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796903603;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=uOCxoiWyj4lNuL879UUqtNgm3h15GBMMiZL5tqB/MHI=;
	b=KNy23C8EZwhxnrt2xPStH1VPwKdgsbt8kA4crHHnV7uV9aRrAKUh2HMgdxdV1qRb+Vhp
	 ClIuEEE2zdR/2FSRpBN9GTwPWG8BZmFkC64oLH8JSyBEw47gFS5Pgz+pTM11YQFGRsr7Y
	 UVIbPhrbuTp6j0Yp7+L2YSmDRujWZSiduwJmicg8MVBvGPLd946XBsruw/BwxwScGHlZb
	 ZR7ZRyUvyvG7KMDleQcSTBvumkWF3ipNmbzeHX6adGfpgLw9ZpxVjV9ZTp4WgX1sH67ed
	 NxvWliF9odzGd/knOBW4K3pkKFvX0Do78pYZKJaYJgaW75qcXRUuk0hybsiLE9FDLHw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796903603;
	bh=uOCxoiWyj4lNuL879UUqtNgm3h15GBMMiZL5tqB/MHI=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=UaxaiPiFpcdlHP+S7eylTQZFuwXwpYHnhpZ+yV9S9lkR+ccRePTti9MqNiPR0V+62
	 Nn8US/hlAOd2dGRPCrGc/RSTng+CljSgJaN8vfjIr4oBcvBiErxlHnrE728b2H0/vE
	 wDKXlQed72U27GjHA7467vb+DWdOKi2j+wRc4JqcyySEACqthtI4lml2M7hrOmOPqZ
	 kacZ7PWz5goAPBvfdoOiyFlPia72J7+eqC8I7FR6dBT4pCgqj+Eb9HBnZHBCsB3HIY
	 paelz0YCrJ2QUR5KllM9mFVpjUthD6vsAFaoL1ZtEqMKJ0TCGrlayAGTwgpQm52p0D
	 N/+77+NeM+eWg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 86D0F81E85;
	Thu, 10 Dec 2026 11:53:23 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 1582F47A
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 11:53:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id EFBA640A80
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 11:53:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SqKVjo1_nZcd for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 11:53:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 30A7140780
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c207::3"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c207::3;
 helo=mrwpr03cu001.outbound.protection.outlook.com;
 envelope-from=radu.pascale@nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256
 header.s=selector1 header.b=mUIbYXJ1
Received: from MRWPR03CU001.outbound.protection.outlook.com
 (mail-francesouthazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c207::3])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 30A7140780
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 11:53:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lbrGmPl8WSNaqAvTuPmf+SuDY4x7a7Q4HU6gFawIrYU=;
 b=mUIbYXJ1E8Rr4zeMZNJE9t5EFrPZPKMvwnrXk43DDEX7DtuJGjasM/XtMB/MkWEb6T6OlA6WUTe1vJZ3CMxFTwiyYt5Wr6Bc3OBNqM+z1Am36hynrfipX5aSNITB5JSJx6o2n/VbquEGbfXTIOSZ/cVpuCfuUmFI9pX3G1/ZvCOEhCBNDXjmkDjjORFMfZzq8pkz+ZKxDcGN/Ad2YUiyjI+1yphrVAZSBeJuRkftWsU40HtuqKjSQEM3hARUzqYKvYes60dPwzqwJrm7oHWX8FFG3WW5enu1P0AVW/SlqGn3EgDHPek4FWUo2Ss5NHIuHP/8hf7z+jSetuMEdAS6eA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AS8PR04MB8484.eurprd04.prod.outlook.com (2603:10a6:20b:34c::12)
 by MMZPR04MB984263.eurprd04.prod.outlook.com with HTTP via P2P;
 Thu, 10 Dec 2026 11:53:16 +0000
Received: from AS8PR04MB8484.eurprd04.prod.outlook.com
 ([fe80::1ee2:acde:3104:5a35]) by AS8PR04MB8484.eurprd04.prod.outlook.com
 ([fe80::1ee2:acde:3104:5a35%4]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 11:53:16 +0000
From: Radu Pascale <radu.pascale@nxp.com>
To: buildroot@buildroot.org
Cc: Gary Bisson <bisson.gary@gmail.com>,
 Laurentiu Mihalcea <laurentiumihalcea111@gmail.com>,
 Radu Pascale <radu.pascale@nxp.com>,
 Refik Tuzakli <tuzakli.refik@gmail.com>,
 Romain Naour <romain.naour@gmail.com>
Date: Thu, 10 Dec 2026 13:54:21 +0200
Message-ID: <20261210115423.1284837-3-radu.pascale@nxp.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210115423.1284837-1-radu.pascale@nxp.com>
References: <20261210115423.1284837-1-radu.pascale@nxp.com>
X-ClientProxiedBy: AM0PR02CA0196.eurprd02.prod.outlook.com
 (2603:10a6:20b:28e::33) To AS8PR04MB8484.eurprd04.prod.outlook.com
 (2603:10a6:20b:34c::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AS8PR04MB8484:EE_|MMZPR04MB984263:EE_
X-MS-PublicTrafficType: Email
client-request-id: 22da8cb7-f59b-45b7-a86a-204a7778c7b0
request-id: d124d1f7-1283-43c0-87a6-08df56b42d43
X-MS-Office365-Filtering-Correlation-Id: d124d1f7-1283-43c0-87a6-08df56b42d43
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|19092799006|376014|22082099003|18002099003|261102123227099003|261022075727099003|261021121427099003|10067099003|261009223027099003|56012099006|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: pU0tvRvQmG4Zv+EiUqKZJFHgMDCrOT/YVcHM0AWwk7QzyB7J6BQm/ir+0ge5JgJmlArIMDSE792s3aPZ5UVSm05I8sqAmtsHRJAnyQ1tiqTL0azR88v9JSYUu7nZowC4Dm8Aqrd0IeCzTX8gJT2Wos5mJ9lfB6DHDZHSyvJfiQ8c4YddIIst//9++wy357bmQPZ3VeUtUqCUGGC2ANCe750TrNNVU428dpKfemTKtYOyV7TKpDh9l/DZpkt19rr6a3Cfv/8tzXaBsc3nh4NguRHPWWNyHOxt7O4t+fN12A2eXo1Z/lFP2DA6h7EnWVJZdpZxjzBRp2GCl8S/AZS43PnA880koG86lWKfvPtyyqrtCjM7SZZrg3QfQqK8AYC8hz6IXYkKzecqSKK5rM+4Jmr1orA/NG1Fd61bPuEuRcuYQMCCN5tj9F65TF2nZOkk5uQHLGynX/a0k/FkIdOUtiEH3CMFZKm4E6HoNIDfQaJi6ydUSp3DYuQc9bR/uTADzoKaMqHUGSjclNe70cDV6aVPukWwuu/DK9/2gvJhLct/s+Y/utClN27YE/4/G169gk/cNe9TX3DFokazE25b5YPYKCGluxCx9LoeD55K6j80NP4giHu2lrB0KrbbnMa2zJ5OHPlzYmyU7Tr9Mn5cl0izmKF6rblTHYphwyJ1eBQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(19092799006)(376014)(22082099003)(18002099003)(261102123227099003)(261022075727099003)(261021121427099003)(10067099003)(261009223027099003)(56012099006)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?zxfcIquZ0HezV/V6tbTRxqAeRhyPZOyX93xqZDjQR9l5I1O1WgKVsQm0Cqif?=
 =?us-ascii?Q?cUu0fmrGYrQs/zga4E6n0REC5P1vcQbC5f8zcxiFm916vvbuqnqrNUcIeDu/?=
 =?us-ascii?Q?Wf0WvLIj+8awQkwTV+dn3RY9vF4g9ZC3oTDjODBQkjYME3cRW9T2TG5qytiL?=
 =?us-ascii?Q?dFK9aMAOoTROMTIl19BhiWwd+++Fek0/25Y6HrtVynzZsl7f+d7Q8ppbSXae?=
 =?us-ascii?Q?zG4dKVqKkrQ5oZhNl9zDLgbxa1+U+4O2Rks+k3mEXfuF3rhN2YUuOzGSIhn5?=
 =?us-ascii?Q?hV6i1YOY9zEEpLiYtqX8yweiSNornSBnXimThy5iZ6Tdl8+782ivAL957NWr?=
 =?us-ascii?Q?s9DXHUu5qkGd41Z/lLFImKy+4J7MxhPYRZ6fU4YMyZdIAXvYj6ZaYrwfk/0r?=
 =?us-ascii?Q?ZSaXLyfgUIaDHqHCGCqit/NHWt1VfVP51GUvLfz2pp73lNHGss1HAaxFq6Rx?=
 =?us-ascii?Q?9sj+xyoGrh3ALJdlDh1pN768rzB6veZtVrTLjW0q2iIb5VEQZ/hwnB3mCVdJ?=
 =?us-ascii?Q?pNA5tu7V90kmOnqnLzHDrcBammfsvimCZw6mSXlQPwBX2USo9hVmUp6ncukk?=
 =?us-ascii?Q?P/huoDElQxzaV/4XEJFpVx7vg6vTj3Okdvd6bi48RmkEuNlc9mXfMtkz477y?=
 =?us-ascii?Q?KV5OZiKQeAW10E//WTlDE1JgD07xcUXNeESfm1IPfyD3AAAZYJs+OLC/21gO?=
 =?us-ascii?Q?TjPOKubZyUyVmAUemDQ4WGj5EtWNLbT9JBByCDkGVXKTwid4pfApl4T9wAih?=
 =?us-ascii?Q?bVXSn7s9fabS4YepjlUD1/qeo6cAnL0VKYYPiNYxnwsW/05HMFNPYHNdfkKN?=
 =?us-ascii?Q?jiMVPjHM6SfNBBFhCh4GKD14ivH+FpiyZUAyuS6IWwgOqMLKSXAiB3KJ4an8?=
 =?us-ascii?Q?1qlZvTW0qeE74v9NssdJVbmOSoKMSSObICvHbFuLo3dA+fAq80sUE8TwIaXX?=
 =?us-ascii?Q?pNX5zsrnbmPdCt1Wk4GIcqjeccL15QjiRt7Ne/JbPqgSxdhI7vL95rEd9aNx?=
 =?us-ascii?Q?nSZg0xNph8AUO35w1SzbjIPstpg5QpJBXR6GPbJ+sNxlDQXSOtPCeNI0NKU0?=
 =?us-ascii?Q?iwyUfBd6Z74sVSMvDuR7n8P6n00UKC/MuT/PiSnwGFQU6YRLRXTcdIYB1hUA?=
 =?us-ascii?Q?URbkVOILAqwiXHOrbtsAtGgh2MvutU7NL08FUrcmb1yX0FpEAjVDvg+Wkm2c?=
 =?us-ascii?Q?vokHxy9oRO31VkZsFEyYsDRBMrfPCOCfXYekbxLeJ2njPeXU22NuAIBR7Q00?=
 =?us-ascii?Q?VrUOxih7lh2wVz3KEGp/DDVvnKEayRtpFHs1avA8LrYfSA9gFY8LJG8lVwo+?=
 =?us-ascii?Q?bjJWXX1N8ZpnOlm9GKJlPVVr0ps8Gi7BMgNNC3wUd+0dow8lBOL3theLS9/9?=
 =?us-ascii?Q?W4cWTM3bf78UCOQ8f6dtmVF+AJfhmYQmLb9uyuy0wEFp9KzmG5at8xqSzKzy?=
 =?us-ascii?Q?FDLnNd1FdYbm0OkeI/2FF2opbdx7canK3hTJX3ZA97k7909BSaJGPwEsjkWK?=
 =?us-ascii?Q?Lj2detjafUmAi37xB9ND++dh4Oxon11zCLhxEzL+m6FbjVG90X9fa7tVaa9f?=
 =?us-ascii?Q?GRzCQa5qBFnixtwwwEFGdLtc2zBspkupXwBrS99iSBg4pwe7JmqT02n3t6Rg?=
 =?us-ascii?Q?IW/h5Q+3H8VtFjZ2yB+Yd1wsiIzO+b6p0GZmOEkTkA0Hb4omqXed5R6B094f?=
 =?us-ascii?Q?dGwlBMsfjD/u8h+p6hrFFlcnuogHhGlzId5gCu0l79TKNyrubr7i77THA1UG?=
 =?us-ascii?Q?c2ZZ+TGn8w=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d124d1f7-1283-43c0-87a6-08df56b42d43
X-MS-Exchange-CrossTenant-AuthSource: AS8PR04MB8484.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 11:53:16.4590 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: giiRanRVodNpv81fCHpgbQA6iA0+FU36957iGninECeOjdSrdBgaH+BL1q0K4d7uDEEmeDioTSa63ThuasSmEw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MMZPR04MB984263
Subject: [Buildroot] [PATCH 2/4] package/freescale-imx/imx-sm: add custom
 configuration file option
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add an option to copy a configuration file to imx-sm/configs so
that a board can build SM with an external config.

Signed-off-by: Radu Pascale <radu.pascale@nxp.com>
---
 package/freescale-imx/imx-sm/Config.in | 6 ++++++
 package/freescale-imx/imx-sm/imx-sm.mk | 9 +++++++++
 2 files changed, 15 insertions(+)

diff --git a/package/freescale-imx/imx-sm/Config.in b/package/freescale-imx/imx-sm/Config.in
index 95d6d73af7..27b5aa16e9 100644
--- a/package/freescale-imx/imx-sm/Config.in
+++ b/package/freescale-imx/imx-sm/Config.in
@@ -43,4 +43,10 @@ config BR2_PACKAGE_IMX_SM_CFG
 	help
 	  Which configuration to use in the build process.
 
+config BR2_PACKAGE_IMX_SM_CUSTOM_CFG_FILE
+	string "Custom configuration file"
+	help
+	  Path to a custom SM configuration file to copy to the
+	  configs/ directory of SM.
+
 endif
diff --git a/package/freescale-imx/imx-sm/imx-sm.mk b/package/freescale-imx/imx-sm/imx-sm.mk
index 43b54cb038..ddb0fc0d25 100644
--- a/package/freescale-imx/imx-sm/imx-sm.mk
+++ b/package/freescale-imx/imx-sm/imx-sm.mk
@@ -28,6 +28,15 @@ IMX_SM_MAKE_ENV = \
 	$(TARGET_MAKE_ENV) \
 	SM_CROSS_COMPILE=$(HOST_DIR)/bin/arm-none-eabi-
 
+IMX_SM_CUSTOM_CFG_FILE = $(call qstrip,$(BR2_PACKAGE_IMX_SM_CUSTOM_CFG_FILE))
+
+ifneq ($(IMX_SM_CUSTOM_CFG_FILE),)
+define IMX_SM_COPY_CUSTOM_CFG_FILE
+	cp $(IMX_SM_CUSTOM_CFG_FILE) $(@D)/configs/
+endef
+IMX_SM_POST_PATCH_HOOKS += IMX_SM_COPY_CUSTOM_CFG_FILE
+endif
+
 define IMX_SM_BUILD_CMDS
 	$(IMX_SM_MAKE_ENV) $(MAKE) -C $(@D) config=$(BR2_PACKAGE_IMX_SM_CFG) cfg
 	$(IMX_SM_MAKE_ENV) $(MAKE) -C $(@D) config=$(BR2_PACKAGE_IMX_SM_CFG) all
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
