Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE809606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 17:15:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ZE/igl7K;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=YV7OKMOd
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 938F7407F8;
	Thu, 24 Dec 2026 17:15:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id S9_Vq7oLCTTf; Thu, 24 Dec 2026 17:15:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 98B1540954
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798132538;
	b=psvXKBsW7Kq9vjWjw30WG3muA5LfSB5Rpb6HPxVEh0cdP9/4VTsMEj2fz5OtGkCD6Spw
	 YVT+FcWKaoOWUjlH6onj14EmVCCawZEZxD0WXdIA/5IKSiVhkgRiMFGtNE21g9Cco+474
	 BeWZeXkIbEOm5uGcTTEVfo8ZqT3QG0R3F+oxWcbtfFWr9fNmXvVPGOoxg7ZDDnCt5urTp
	 ZrJJOAUUD2QmGnmYhsKYpMg3HyiiYxW3Prwp1mvkzS/FVvD1CwckbeXr3eVNh2vndjZ0G
	 /a8/YPy21ySGstD2XXCnCLjSqs7pkkkVmACviGuYhq5YpG4XQx9TFNoFpFHrql24gjA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798132538;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SLBlob-MailProps:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=YhJkenSvVmgI6FrRpAWJTQRuclAYYMGhcTLyn6XNXmY=;
	b=lNx27uFgQQwVgXvL6fIDhHAbaJV2SU5CFRfzPxnRBHQIdQ/DKooPkMcznRCx/qR0TNkB
	 AcnN/r59cN/apmQiq4uq4Ul9tgfKkbjUtcCIeewjl59JqUNOAOdLyTUPe04/I5wBM9cAY
	 UpyixSFJlq9/LuhAR2c3eHDLPTTiZedAAv0qatlkpl2N4CryeDf/bio9gRsu7v2vTkJAR
	 4zocs9Ow6GyJ4HtOz35+gN9ENcK7+/XSqB7KH/hIyOJN30WfGl17t2xusONPprbGuns8S
	 WSaI0L7d0XVog3a7jlHX1uPI3RvwBhZHhK4huERvJuWPWJsrfNxV+n9hvAmbHNjFZ4Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798132538;
	bh=YhJkenSvVmgI6FrRpAWJTQRuclAYYMGhcTLyn6XNXmY=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZE/igl7KiPD2ZgqE8pEUFLbL8lKfaPUNEOamhtIXZpwvBSot9DOzYGS2RjzWMiHmP
	 CKl9ccCYZz1ijXl5FHMy0KhEPsgwJG6MPEZ+udTTGRvK7fONMMmPVfmD1muvKBZrOd
	 F2lVmSnxAuaQcsrnrcSRhPwqJ79qiYEbs6+0bV6KhH+0kkuPbg1c6Q7rz/nPFftk3X
	 fKerhodWjcXDS5CMWCpT7Yeu6XEo2fy5sAq7Ut/PxZv26u1mI85GW3kEaw+IvYbhJ1
	 Ch6w8AA31a56OAW3VjT9ILQjnEQtYyIQu5VfhAX7nIUUT9Gzt2FDK/9NebvDVx1Ml/
	 AqQjZU3kKpzTw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 98B1540954;
	Thu, 24 Dec 2026 17:15:38 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id E5346389
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 17:15:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D21BE80E61
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 17:15:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AuII2BCOjhQS for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 17:15:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org B41BE80E95
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:d40e::"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:111:f403:d40e::;
 helo=meupr01cu001.outbound.protection.outlook.com;
 envelope-from=tfx2001@outlook.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256
 header.s=selector1 header.b=YV7OKMOd
Received: from MEUPR01CU001.outbound.protection.outlook.com
 (mail-australiasoutheastazolkn190100000.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:d40e::])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B41BE80E95
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 17:15:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AjhJ40NgFgr5IKrdsng0A6qju08s86zpq3BiHNHY9OM=;
 b=YV7OKMOdPX93A+f7GJtYzR0PmK7DzGthfoEeUvITlpenW2BNVv0xpZiSzTQ2wY5g5mWjp08DfDbz4eETM+b0OpIz5TAwXcWO48ABW0mKXiWe42GpHuYdojSzE2wHGjHZDUXf082XpcejFH7Y4JxoLACy7raiC3XHrpZfHZVUXtXnwkUwJGv6rMgLgYvMVjYlkNmYL4zF4z0BlXnQp+PHGojum4kfpVCuQWPJNS1QS4O09zW6p2u9s5HBEe/aaprsBZoyiY0Jpg3CiARMgpKjgYIODvorYqEcB9TmSauem9M6Y7Xk2u52i8SSo9OC1RAEOu5Uaxq4viiooHItgkCRfw==
Received: from SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:261::8) by
 SY8P300MB0679.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:292::16) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.13; Thu, 24 Dec 2026 17:15:25 +0000
Received: from SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 ([fe80::338a:60df:663b:c222]) by SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 ([fe80::338a:60df:663b:c222%3]) with mapi id 15.21.0755.011; Thu, 24 Dec 2026
 17:15:25 +0000
From: Fengwei Tan <tfx2001@outlook.com>
To: buildroot@buildroot.org
Cc: Fengwei Tan <tfx2001@outlook.com>
Date: Fri, 25 Dec 2026 01:12:07 +0800
Message-ID: <SY8P300MB0041FB82920265F9B1BC0360B526A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <SY8P300MB00410BE792418F9833941B43B526A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
References: <SY8P300MB00410BE792418F9833941B43B526A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
X-ClientProxiedBy: TP0P295CA0008.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:910:2::20) To SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 (2603:10c6:10:261::8)
X-Microsoft-Original-Message-ID: <20261225-gstreamer-1-28-10-v1-10-cce02d1837f7@outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SY8P300MB0041:EE_|SY8P300MB0679:EE_
X-MS-Office365-Filtering-Correlation-Id: 2fc0cbe0-70cc-45df-d40e-08df61e17fda
X-MS-Exchange-SLBlob-MailProps: Cq7lScuPrnrlC5lHdFGci+YUsdS3F/CIxOoAx8tQFWnUg4qCgboy40sXpfaZAwmZ7H6j39A5bXagaj+GD7jCw6l5SdoSF6/NX3vvTlCV5opN8UgtlbWl5ewtFcl3m0mvTQlfkkaHZE7N+naitbFKh65lSa9CClmaQGXzjpAAtGkDHrDovyvTUUnAYdcMHyIbclSs1uwQ6j/7K5IbkuBCTePCuu1YH0SQz8SH6GvF2UeIxd3jpMitJDe6ehV6Eb3SZUoBXC4le6z3O/8PtrKJD11ImDFzFqijlm/6yPxZAOfJKo97VQfZFjsipdepT/wOISrOR7dHrrhHK6Fujwm83ktjqU+xVwWuJ/eEidFKIQuezojYc4Beln98e8vOFa80aob5Q404GcQQaIsFXDAyisw1zLO4LvbbYoEl/TGE457D8AqkF+/hk+G2mWENH9yaPDhJy2s737c25x8stpPTZTbv9d8YaSZmoVF/z1JNLcTAL+VYg1PIw1M55yQb4p4NXUSVkxrsB9x96FtXRUaIbckz6QKDa9PXzLpI+Pl1pfdXjg5KFW4eDwgPs2x9rQnZrPjlbTzOh8Su2MguePm0J1Q9bLLgEwgwH4NG4Kx+eJ4fSYVN3800ed4LnZUUd9Q0Z9M8GZDfCBCz+uNR+sZSIZMchHkfmRH0VrfqzP15wBujDtT9gUl6yWgsVLSb6HPbje8YA7Rw+b9dWYrfrr/Zwtqj4skwPACHK/ff0N3RkTpcdOPXeYnnQsH/njYcg08vzfUuVb8Gnvk=
X-Microsoft-Antispam: BCL:0;
 ARA:14566002|51005399006|19110799012|8060799015|25010399006|260925184616899003|41001999006|23021999003|5072599009|22091999003|24121999003|24021099003|15080799012|261223233016899003|6090799003|1602099012|40105399003|26121999007|440099028|3412199025|4302099013|26104999009|10035399007|1710799026;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?dlFJU3dxeHlTUUxienpQM0Vsd09jbWg3QXhhTVV3eThpK2JFTnJ3NHRPZlVQ?=
 =?utf-8?B?UFM0OTVva09xc25ManRMNkJTUnArU0xURUNoclVsM0RRc0hpMW1WRGJWREtx?=
 =?utf-8?B?cWFoME9IZE16Nkl1ZGEybGovdHdIR3ptelZEaHR2V1pTVEFLVlZQSURjWXkv?=
 =?utf-8?B?ZlY1TXN5MkRnQVc2RE9YMWNkWlhsMGZReWppS1dxcXQzZ0tjYUZ2Zk9LV0Jw?=
 =?utf-8?B?ZXhaZkpwY3RwVU84Y3NTbFhZaWY1SW1OZzdZRHZUcU9Qam5XYmxablpINlQr?=
 =?utf-8?B?bnp1SmN6dnpTaHgvOVk5RjY2UU8xQUtwVHc2bzh5SUd5LytFczBpbS9CWTR2?=
 =?utf-8?B?RURFTnJXRHFoc2Q1TE01RVY1Y3ZKYUlwQ1VkK0NYQ1Z5dFB1Yy9vK2sya21Z?=
 =?utf-8?B?OG5ybDRlVGNQQ0paa0lTMVJmWnJLcU1MNFkrWVV6a1VuY21YWDcyenMxenlx?=
 =?utf-8?B?ZWF1NmExYmVrYWtMbDJSU2JGUTd1WndNejVwdjhRVTU2elgybytXcmMvMlpr?=
 =?utf-8?B?cEZMK2tPdXFjSmNWUkZibXlPM1Z2N0I4MFg1aVhkWXZ2WGpySkxobFdhVE5S?=
 =?utf-8?B?aERKTk1SQWpsc0tySHpMb0x3ejJsMXBFcmNqbnUzVkcxUEd5bnlvUENuOXV6?=
 =?utf-8?B?ZEppM1hvZkk3bUdaUlUxYzY1aXJZV0tiWkVFcDQ1aFkxTmUyMUljMFVIbE5P?=
 =?utf-8?B?Z0U4aGVjV1RDQVdES3JtSkx6VFFQVTNZdWpIVW5LU2dEM1NINWtNeFFCbXA3?=
 =?utf-8?B?eUVTUEdha2VyZ3R2VE5lVmx1anY3MU9mNnVsYXl2bWFMNXhjTHplYzRDWXlP?=
 =?utf-8?B?VFlpdXVCUkxVV3ltVCtxQVlXemswSWRWSWkrL3BtcEhZQlVNaldIUDRrRFEy?=
 =?utf-8?B?dkNGbnU4R2t3amFMVGhwL3VRbEc1UVkvRm85eDhubjdqeEQ3TmFDVW9CSGhr?=
 =?utf-8?B?cjAwQ2grTWVhQ0E3Q21xVTBVdGU3VENsRWR2Zy9EUDAwWmFmSndEaGVCcmJ2?=
 =?utf-8?B?WUxoUFhmWEhzSmxOSmxhb3IvNWtUU2V0TW1ZbldpTG02MGN2VFdjYmRrTE1D?=
 =?utf-8?B?UTdsREl5aFpGeUsvNTYrbFB1MHYxN2tBSzNrMlkzSjE3Vmplc3oxVWlyWkpI?=
 =?utf-8?B?L29sQTF6em5kTm9yeW5jUkpNYTVNNmNIUWFOWjZ0WmN6b0p2eklXZkl4aEM5?=
 =?utf-8?B?bEZUV2VrZGJjTG1kdDYvV3VEMlJkNXFjNXF3ejQ3K1ZZOWxneVN4K24vZkE2?=
 =?utf-8?B?T2xLeVNZOStjem5sZS95U0RQUFlkMWhsNnpsdlBmRXZpTldHaGdYOTEzQVhN?=
 =?utf-8?B?eVlQTmFBQmtzZXplYkRNNlZhZnp1WEN4bmdOb1BLRWR6U2hYSS9tdzE1SUlF?=
 =?utf-8?B?ZE9Hak8ybklKaFVyZGI4YXR5bzBkQ0xuVm1lUVJnSnYxbGlBeDhONEt4N3Fu?=
 =?utf-8?B?QkR4L01FZVJFNG05RVJoVHlDdDRVWDY3T29PUWpIbkxWelRmM082eFExUnJN?=
 =?utf-8?B?Y2Nwem9BQlV1R3BRQWI1ZzJVTVRKTFlqQy8wQ2ZhMEF0YnQxMXkwbU5qbFZJ?=
 =?utf-8?Q?ddzGgu5M+od4rCpWwUNR9rt+g=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TzgwOGVJdnZFdWlqNm5LMk5SV0FSckNDYkpOeXlZcVdTeGhiN0h2K2FuaGpO?=
 =?utf-8?B?RE92UGVGVm4vMzRsWjVLTlpVdk05TkgzSzVTS2JNRksrSGRwODF6b21VdEJS?=
 =?utf-8?B?TTZjaXFKNU9UVEdONEpnQW9UbWhIenN1eFdXV25ET0ZBZ1g1MkpqNWw3TFNW?=
 =?utf-8?B?akNVKzRqN0M4cXd5RWJaMERLSStzNFJnaFQxSmRIKy9lS3IyOTBoc3ZQVldY?=
 =?utf-8?B?NjRlbGljakdoT3RLUC9IajBYWEkxU1NmTnFNKzRxYkplU2krVkxwK3gwajhY?=
 =?utf-8?B?MTdWOTRuYm1JaG5aMVhrc2pnbnl4N3I2TEJUcGw0YXNwYWsycUNRRjJPMHdV?=
 =?utf-8?B?dndMMWxvVU0rcThpWVlOL0lkMk5KcWNCMTBSaHdFemZad0FNbnF6YXJhYnZQ?=
 =?utf-8?B?Z0lCSkRqM0J1VEdiWWNYQTFVSDBoYWhyR1FEQVVLN2MvNWtFNWI0MlpQOElB?=
 =?utf-8?B?TUdtQ09SK2lqN1Vic2RaM2lSWUUxeXdQSFQxZWxLVXcvaDdLaFZBeG9aL3ZD?=
 =?utf-8?B?Z3Vzekw5NElpZVROK3hVUERJd2x5ZGkxT1JqczBZek9Mc0MrdVFsWWN6WTR4?=
 =?utf-8?B?eHQ3djFHRVEwN0tPN2N1U0d6cVB5KzdUeVBzY0hOY1FMdHdWMW9oZDZHSmRP?=
 =?utf-8?B?NStmbGg4MjQzZGVjNCtoU0tpVmhqTHlBVXVFd0QyUU81aGdyOEhJSjdCZElY?=
 =?utf-8?B?ZThlTFMwY29HdzdVOGtPMnFRdHRzN0pDRC8yUGZNUW1QVmNFN3duVkYvaDV5?=
 =?utf-8?B?dWlDN0xjWEFkQ3BkQW9jMlZsamhadk00UEoyeFc0bUloK2dzWWl5NUE2QmhW?=
 =?utf-8?B?NVZFVjZqdmc3RmJvQkpINVd5KzVIbnZCWkFQNkgrM2R6aHVnVStvdm4xTy8x?=
 =?utf-8?B?Sm1maVkwZzU3SlZqNTdwbzVCNkVHNHdsRmt3dHN2dytoU0w0OFpjQml3NmhT?=
 =?utf-8?B?NnZnSi9yRU9DaGFBd3BtOWdYWkhxU2VTTzlNaWVINlZQM3lZejBLckZidU93?=
 =?utf-8?B?VFRKM3A5VkQ1M0h4aHpEWGZkcUFuVzdvcllZUW9keG4xVG5KUUVWeUZMRGhV?=
 =?utf-8?B?SWcwalpnSWpyUHJqZ1NmQ3ZLWkY0TlRRK01aaGRIRjI1WUJSYTE3ZGJ2UERL?=
 =?utf-8?B?NFN4SW1Tb0ZoZTJPRFJLU0dtREVPQ2RWNHAxbHZLTmNUNWYvdjE1dktkV0g5?=
 =?utf-8?B?SDBMcjhwRkRqU01PbjRJMkRTS0ZyTkNwZUNVbGFjWmMrUC9kb004U2p2dGpa?=
 =?utf-8?B?ZEhIUGhZQStMWkNWQUpOYURFUkVBNTVVd3lwS1d5bURGS0xtUlpxYmpiZHVX?=
 =?utf-8?B?R0I1SlZxbmU4WmNLOTU4SjhSazJQSHJJZjRQM1F3Z3ZWM0lwbFFSa2pvTWpu?=
 =?utf-8?B?bktEbjFIbllnL0J2ZVdLQjNtZVA5ZE4xVlprRkVWekdyMThjYlcrZ2phaW5s?=
 =?utf-8?B?eW9PRDQ2U2hBNDlDc3A2SFJ5ZVYydzEycjM5TFNOSGJkNGg3RWFCbXpRZVow?=
 =?utf-8?B?OHR2S3g5V1I1OWtlTSt1dTE1YkN5UXRLTStaYVNia0hIalNhc3lnTGZpai9x?=
 =?utf-8?B?TzVRZFNtbUVOVURidkFjNnV1V2J5S1Z6dHkzOEFQWkprdGUwbG9wV1hNNnRD?=
 =?utf-8?B?c1MzdExmRnQ0TzFWNEIzN3E1bEpvUHNLbWI4d1ByS1IrVVVNK0E3YXNDc29a?=
 =?utf-8?B?cFYrNzR6dDBld1VFeis3Rmp0U2Z6SU9MK2RUSjJWM3QxMlhOemsrRTV6MkVG?=
 =?utf-8?B?ZTFEM1hsb0p0MHBWdis1M0hYSjl6S08vMXVISEhaRWdzSnV3ZGZ5Rk5xci83?=
 =?utf-8?B?NFRDdUoxQzc4OU1ucUlVYXMxeUFZc28rbWZRS0FVMTY2U0FaYWxhVWZOYjNt?=
 =?utf-8?Q?mDS8I086mVb2B?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2fc0cbe0-70cc-45df-d40e-08df61e17fda
X-MS-Exchange-CrossTenant-AuthSource: SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 17:15:25.2041 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SY8P300MB0679
Subject: [Buildroot] [PATCH 10/10]
 package/gstreamer1/gstreamer1-editing-services: bump to version 1.28.10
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,TVD_SPACE_RATIO,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

For more details, see the release notes:
https://gstreamer.freedesktop.org/releases/1.28/index.html#1.28.10

Signed-off-by: Fengwei Tan <tfx2001@outlook.com>
---
 .../gstreamer1-editing-services/gstreamer1-editing-services.hash      | 4 ++--
 .../gstreamer1-editing-services/gstreamer1-editing-services.mk        | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/package/gstreamer1/gstreamer1-editing-services/gstreamer1-editing-services.hash b/package/gstreamer1/gstreamer1-editing-services/gstreamer1-editing-services.hash
index df331bd7e4..ebf11d87fa 100644
--- a/package/gstreamer1/gstreamer1-editing-services/gstreamer1-editing-services.hash
+++ b/package/gstreamer1/gstreamer1-editing-services/gstreamer1-editing-services.hash
@@ -1,5 +1,5 @@
-# From https://gstreamer.freedesktop.org/src/gstreamer-editing-services/gst-editing-services-1.28.9.tar.xz.sha256sum
-sha256  23caf8439ba063091da226e7a1774915848105ff47ebdbe7773fffa21a094692  gst-editing-services-1.28.9.tar.xz
+# From https://gstreamer.freedesktop.org/src/gstreamer-editing-services/gst-editing-services-1.28.10.tar.xz.sha256sum
+sha256  c3a0deecd43ccf74078c4e04bcbc257ce7a123c2bf0645f2301b9e7270dc4755  gst-editing-services-1.28.10.tar.xz
 
 # Hashes for license files:
 sha256  ad2eec519ebd4b5df86ea84dff24ae3bfa2edea846a703b58902dd221ae375db  COPYING
diff --git a/package/gstreamer1/gstreamer1-editing-services/gstreamer1-editing-services.mk b/package/gstreamer1/gstreamer1-editing-services/gstreamer1-editing-services.mk
index 2a7ec992c2..637fc449d7 100644
--- a/package/gstreamer1/gstreamer1-editing-services/gstreamer1-editing-services.mk
+++ b/package/gstreamer1/gstreamer1-editing-services/gstreamer1-editing-services.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-GSTREAMER1_EDITING_SERVICES_VERSION = 1.28.9
+GSTREAMER1_EDITING_SERVICES_VERSION = 1.28.10
 GSTREAMER1_EDITING_SERVICES_SOURCE = gst-editing-services-$(GSTREAMER1_EDITING_SERVICES_VERSION).tar.xz
 GSTREAMER1_EDITING_SERVICES_SITE = https://gstreamer.freedesktop.org/src/gstreamer-editing-services
 GSTREAMER1_EDITING_SERVICES_LICENSE = LGPL-2.0+

-- 
2.56.1
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
