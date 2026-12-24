Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86E3B606A320
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 17:15:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=UYAwhlFn;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=bRFzOfB4
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 635D440705;
	Thu, 24 Dec 2026 17:15:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5z1RMG_KyOxf; Thu, 24 Dec 2026 17:15:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 6E18240707
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798132528;
	b=auVTQpl8YXk/PYXZoJfurK0a8y1eLmoXtGxzgvbPPmnv3Zbwbwwgf6KYDUQoZGyg0H5+
	 RiFecypc5s8+fhbjMjPvjKXibkGO/RGtxNyjF62nWECu531ZIzJca4/GDZahSuetV7Chq
	 WfIDcTCRf+TUovHl9iW+xKOLUTfR9hvg72P+0ScrOtKGRQl6XhgFjEOmm8JjZOuJc/T0e
	 R5XaFFDGeryVSMm22+k6u5vNp6awY6zyeRauXX9fUriG5D2xbCLKL8oyMx4ObWSf831ni
	 BYzgD62Gu7BFB7IaKRy0x3RGL5xSScK+KuDzScKiNN3h3FFdP2wRP5XAuHum47AiIXQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798132528;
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
	bh=rwZWLJNk6H0uzO1dr4Kjz6AdGimkZOU3L1WkDIoeixU=;
	b=K6HG+WFC3X82OXET5kRHlGw0F69ych8A2b2PvR2wNPZnwfGvM5N4GzS4rDBCi8WV0u+Y
	 JHwuU0DxDpa68FLe9+rjMy0ovzbg6XYQomTYpwZu2tDXV95D7i+15Omz52KfHZr85juvN
	 Y9auQQin+Z+vRHTgagUptkT5vlcv+0kz9ooTYSTA8nCKvr62ctTaQ3gfUKXRtwbM9m66p
	 KdhlMdUe5Nyp2ToO7daGtomXdymGG9G44VHi9Dxi+KtflDpMNJjd3TtqBhT3pFKYjlK7c
	 SuHP3WJz7dEexJ8mFq3S5xBGKoVs27ktlg7EtYyNhwB4sgGlSw6lJBgqJXab4GZy/9A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798132528;
	bh=rwZWLJNk6H0uzO1dr4Kjz6AdGimkZOU3L1WkDIoeixU=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=UYAwhlFnElNY5+4LvTs1ayX/qB6wlj55FwW5OBXyVRk9M/sd6Mc3bi+VBz/NH/d7P
	 Ifm1KgrJlQO/uY14PhVW0tKlnyZVg7r/GQohppchUm2I8jYsgkrmgcdxmdpjmGqLzt
	 n7gBDVm6nE1T3IioBcgA+57MJfitepK2gyW6xI5G8y6UgtS8fFFjRvkX0kD2rgbLwo
	 uWWhsJKwJJgpyUJJzY1W+Sar1rIt7p+JtSydD6IuPObHgqcixxzogdP8LmVkyIwlwf
	 iYFonZ7cdOY0LOz8Igw+p5VX0Sv6jsLvpRPqrcX8azGkl3xMcxqD+1eNHwIE5AZPvl
	 iU8zgZjQC7Z8g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6E18240707;
	Thu, 24 Dec 2026 17:15:28 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id E30F975
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 17:15:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id DD2FD80DDD
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 17:15:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JIWcKVA57TIw for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 17:15:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org B8B6480DE9
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:d40e::"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:111:f403:d40e::;
 helo=meupr01cu001.outbound.protection.outlook.com;
 envelope-from=tfx2001@outlook.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256
 header.s=selector1 header.b=bRFzOfB4
Received: from MEUPR01CU001.outbound.protection.outlook.com
 (mail-australiasoutheastazolkn190100000.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:d40e::])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B8B6480DE9
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 17:15:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fKXret5IMj5nTFQd5dxJd2yswYQjPX9mXmbhUKqSf5M=;
 b=bRFzOfB4giuYsACW/OLz63uqx1W18RmEprZAb9fcOao++77D0tvtljFb3ePEc+61YdyORJdsGXesYMazvKH//xUMoZTsvkkEF7EQx+9bY/Fuj+EhWoFnChyCG5JfSQbC/dRHkJ4Vd7YQ9svCuPZgADLq3MNDl5sjTIHpPupgLj5s565grGAvu6aSrfBhtcxNKePQVWRZpOZl69bpP5F+ONiMJPOCCmm0tOwCqCxMJMVITbNi2bhrfs+TRxbKi4NVB2XQ6tuM0yuS1xTyreICV1qBwKvUGkC5lofgZknXCkplhEDzDbxXS3kKJGeYnqTH1mPu18u6Gvh+xwEDKAPnXw==
Received: from SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:261::8) by
 SY8P300MB0679.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:292::16) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.13; Thu, 24 Dec 2026 17:15:16 +0000
Received: from SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 ([fe80::338a:60df:663b:c222]) by SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 ([fe80::338a:60df:663b:c222%3]) with mapi id 15.21.0755.011; Thu, 24 Dec 2026
 17:15:16 +0000
From: Fengwei Tan <tfx2001@outlook.com>
To: buildroot@buildroot.org
Cc: Fengwei Tan <tfx2001@outlook.com>
Date: Fri, 25 Dec 2026 01:12:01 +0800
Message-ID: <SY8P300MB00411ED0ED66367500F76CD3B526A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <SY8P300MB00410BE792418F9833941B43B526A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
References: <SY8P300MB00410BE792418F9833941B43B526A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
X-ClientProxiedBy: TP0P295CA0008.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:910:2::20) To SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 (2603:10c6:10:261::8)
X-Microsoft-Original-Message-ID: <20261225-gstreamer-1-28-10-v1-4-cce02d1837f7@outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SY8P300MB0041:EE_|SY8P300MB0679:EE_
X-MS-Office365-Filtering-Correlation-Id: 9465b98e-a97a-478a-2c30-08df61e17ab5
X-MS-Exchange-SLBlob-MailProps: YfhX3sd/0TWTq462A1ci1xfPBdi3ebdlwA6KGF/whBN3G+GAHi2SClWhNIoiIZmLnvVdBw6Bc/VE910kGApNBRiDBNdVRSOWiCzufFNmbZ3C9kwbvgFjO01Oi5qfOvf6dsrGz2jhCy466rWnb1oiFmjqnP952aYPaB8YvcMRsGAK43MgjMQJ4BaK8AHqj5A/Hhll5uiq7kEisn5WGkW3gTraJA2F41gpHXkqXXnYnGAxWVQSRc7XZFOa8/xcFJXFj04d2MYuHxo7hikbVOz87zEBcg0mFcj9rI6tAgu2KKA6qKIqZQUE55OZQbnirC6A8UKNinHms3zlppE2+ll9qBItXPcNTLSdQfk1rRVQyiYvdC58cTSOuSBsFgtMrTk3ByTdUj3IgbdqrAQXejama0IrUrcM86ks5NsakR5AEX1yknQ9I520xpvqvM3Dve5QKq+99NJoG4mH32/FRvSUK1OHnHnSeKQ0NdVTOLIKDyCIxos4OFc0C3ZAH65EwY5uRcbME4Vs2CL0iIcmeHJFrlmW8w78RGcybrGUxBDFKIApfHmYx84Rad00m3pU6iPgLJr8hB+Ov4bdkxBtxsJR9SVJwJc2SZuIF4GFySdR5fmN/LHdg5Cwd/wWxpm/lcSm2aBD2zkzesYZWd58/k9i3UVl8aO7CuTmt2HEt3VqJm9PUYUF8EBsJVEwYywY+r2hlKvut6pRxG0DMYnG2I8aqIuoC+RA5cj2DhLt68eOGiVQg7zqjokW34ihREeIWcxIlp9cPk5EfgWXlcEo+UwKMPGijfO+IswOxqPe11EJkAw=
X-Microsoft-Antispam: BCL:0;
 ARA:14566002|51005399006|19110799012|8060799015|25010399006|260925184616899003|21061999006|41001999006|23021999003|5072599009|22091999003|24121999003|24021099003|15080799012|261223233016899003|6090799003|1602099012|40105399003|26121999007|440099028|3412199025|4302099013|26104999009|10035399007|1710799026;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?aEpqY0dXcGVOS2J5bGtPZ3JZdFp1bEZRTUtvZlFrSTBmcVdDSiswNEZNb0V3?=
 =?utf-8?B?N2o4ZERyTzY2SHpTcGovakRYUGhZeHJkTFliTEk3d3Y3Wm1jOFRWNjY0d0h5?=
 =?utf-8?B?UStiNWdJejRlcDNVQmNZcDE4QXVHMEpjRGtuVFMzZUx0RjhJU2M2NThNc1kz?=
 =?utf-8?B?dnpiZUtXRUN0aUhPNlRhbm9uRFlVWTAwNG1zOVVJTkNTVC90MWNaR0lobjhk?=
 =?utf-8?B?VEVGS1Y4WHZHRmJaV2FTUVFyTzR4eHVDMUxLU01XUE5xNDZSeGo5ZU0xWWJ0?=
 =?utf-8?B?cEhkZTRYdXlKbTk3VFphcG5wWnN2Y1llZzBwTzhzeW1GU3BkMCtWUkx3S1ZS?=
 =?utf-8?B?MnpML3BlWkFhRVQzQzlwSDU4MGRGL0FyQ2xCOHdPcnpLV3dDdHRGbExFNnRn?=
 =?utf-8?B?YzNaTi9CcEJQZzg3YmsvMERWeFowOW1TNUdrVktFUWNqZFNMaWYrSm1UMERt?=
 =?utf-8?B?SEFEK1ZqckwxY215NnR2dS9lendHQlJtbU1TY1Z2R0xBaEN3UmxFeUZRM1R2?=
 =?utf-8?B?eXN6ZmtPTXNqbEVWV1VobnRHY0ZQZHJ3U1ViNktZYUtVa3NyS0tuWnNLenht?=
 =?utf-8?B?a1hIZldHeGJvT3pmM2w0MmRxK0JQSGFHaTB1YXRtQmpTeTl5SDlKYVBmQnl3?=
 =?utf-8?B?Qm1LUW40U1Fnc3BoQlpaS2lwa2tXY0ZSdWFYZjhHN1hEREFqVjZUV3prem5i?=
 =?utf-8?B?dHVvdTlsdWdSMVF2RnJtdjRjcnlrcExnMHR4djZadEJ3SDlGNW1VTzVPSjRq?=
 =?utf-8?B?OTg4UERrTG0wMVZmUllOUkwydHhmYXVrUTB4UHBhaVF1dFkyaWV1NVlldWFa?=
 =?utf-8?B?Z1F3Q0tVWlEzM25OT256UlJUQUNZY3hiOCs1Ym1UUnFrclMzc3lZNlhFSmZB?=
 =?utf-8?B?UTEzQU1UVC9NN2tsdS9BSnBNUnE0M0M0Q0tSQnpnMmJub016RWJObzVYc1lh?=
 =?utf-8?B?ZVBYZlhZY2lRK0NjZ0Nwb0xGRjBqZ3pMYVJ2UkRsbUtDQjZpVHFqTURRaUs0?=
 =?utf-8?B?bU9UWTBMbkpFTFVFTzNjWnJMSnI1VXN1RkhyYUtmeFZkZ2NlUDZ4VzQwb3lD?=
 =?utf-8?B?WGxNNTExMnBSVXY3VytCeC9xdmlYYlMzMVJIZ0JaOVRoeWdkYUZFbEhVZndX?=
 =?utf-8?B?aFdmSWZVcHlyZ2lYWGE1OWsxNmN5cCs5VmpNcC9Vd0FuRnRkcmtnN2pIdVRB?=
 =?utf-8?B?dTlRUEhFOEZPc3BGa2JvMkM3Z0tMUldva0o4QlFwQmdmbXdsNEJXYUcyUHdX?=
 =?utf-8?B?OE9TK0FnK2p5VFg2SUFVclpRRno3RlpzcnNNYW5nSmNGM29KTWU3S0ovSkdr?=
 =?utf-8?B?ZUs3REhBWGNBb3g5c0h2UjhDaUJud3JoRmEzL0FqazJGUTJpajRnek9vUm84?=
 =?utf-8?B?ZVFPY2ZabGdSK21nUURLR3lQN0JNRjlSRTNuMjZMRVI5cm9ZMVVId1dIQkIv?=
 =?utf-8?B?YVFFdmc4bHJ0MHBDVTh0TWluTWFCaUVtd1FpMFZmQmRQbUdscDg0WGdCMXk2?=
 =?utf-8?B?VS9qQmc3b3F4SjJjTVFGRFZpdDRXRHpiQmZOd1hBSEJNSDBuRjRlMXhYYy9U?=
 =?utf-8?Q?fv6U6Z482GxJ3giHDqXZnQXf32yMYFb3O7j8JVOqAYCYLd?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Z3BNNkxnb05RMDIwdTFJSzFaVUtsemNpSzI4bG5CSmxURTVzamZLZHBpVjFP?=
 =?utf-8?B?d0pDTXNFdm9ITnMrOVl3STc2UlVIS2FXcExXVldDaThMS0x2aWdSV2pyc3NO?=
 =?utf-8?B?M0k2Ym1wbzc0MGJvZkY0eC8vNzdjdmgwVkc2Sm5pVUhuYUJaTkE2TER1bTk5?=
 =?utf-8?B?dlBGa01LZXVpUkY1MkdnY0lvKzJIRGc3R1c1U3RMMkxTRFRubnlxMHZGL1Y0?=
 =?utf-8?B?a1VHYURzVUkwSE5sVHdPMjdGQVBkZ29FMTBOZ0p1UnJzVEIybllkSDZoKzQv?=
 =?utf-8?B?WnhLU0tESERhMktidk9wZDJZOUowSE5wTWFDeVBDa1o3c2NvQWVUc2xETzZs?=
 =?utf-8?B?N05jWlNTeTltK0xDdjhBb0pBa1YrZ0Fxd3Q1dWxoQmh6aGtjRlcvUGJiM3F0?=
 =?utf-8?B?YTY3V1JydHVLZnJDS2lYczlDY3NjOU5Fc0gvVmxPVXJhU3l2MzZUS0RQTUd3?=
 =?utf-8?B?S1JNdUZhbzEvdkp0aFpFZ3BEM2ljL1BtTjhrWDVhdHgxODA0bk1PY2JpS1hB?=
 =?utf-8?B?STcyN2p3WkxqZ1Nsa1dBSU02RlNTS3RQVUNtanpEeFdhNnRwK3BmNVNLMHFN?=
 =?utf-8?B?RXlyeFA5Q1pMM0wybkxHZDNwMGlxL01UK015MTV4NFBpNWZUK256TURPbGFo?=
 =?utf-8?B?L3VvajNWeHpkak5MTSt5bHVCM1BWSWFLV1djTG4wbHpBT3V3UUoxREx6MGY5?=
 =?utf-8?B?QzhIRWxvaHpralNJRDllZm5DQVB1UzQwRGNaTk1LUFpsVzVNRVNZL01RYXVE?=
 =?utf-8?B?cVNBKzhYNGlzbm1NajhDM2FoQXdUL1BmR1ZGdk5QaWVUeGFQbEVTemNldEpE?=
 =?utf-8?B?d3NZRHNINWFYdVdNTGZnRWZra05VamdnVzVoMnpPT3QvVTZ3UHZRdmdlM1FL?=
 =?utf-8?B?VUErdWF1di85eERCQkZtRkN6TFo1WURzWGVKZXlvRlRNM1hQMEo1VEhhUHBs?=
 =?utf-8?B?TllvaUhweVlTVlZUazR5Z092N3JrejRORzhQeGtzYmVNdzljNDN0eG9xemdQ?=
 =?utf-8?B?dlE4MjhwSFVMbVJjanZvYXZBRGZra1Y5cThVSXZFaTBjTjMwRk04dTNGb2wr?=
 =?utf-8?B?d1NGT0FvdlFhMC9kdktmdG1EdXJ3WUZlMlV1dUhXUk9udUMwNklJTjY5VUtX?=
 =?utf-8?B?NVZtRDE0NnBsTGc0Z3h2NFl3Rm9RWkd6aVB6S09NVVRZSkI2MUZmSlFkcE1p?=
 =?utf-8?B?dHJwdllBYzV3WGxWYlNna1o2eTNXc3d1akNIUHpVaVo0eUdlQXVETFhzZ1hK?=
 =?utf-8?B?RlEyY1c2b2JuWVF5UXZua0hiNWtVbkJUWG9xbUwrMGh3K0NUbWE5bm9ONTJK?=
 =?utf-8?B?b2R0L1pQYko4ckRCbGtwR08zRW81OGdPcnk4bElud3prejZFVGtaQmtXSm00?=
 =?utf-8?B?Zk9CS1dXQmNBeEhSaW5HQkUrS0d0NlJJOWp4SWxQUjgyWkpXSmZjSXVNTUV2?=
 =?utf-8?B?UE9GeTZLR043WWNyYW10NVhvTDY2c1FVMm5VajhJZmttWlFUQTZqWFBqVGw5?=
 =?utf-8?B?WFFsWEwwdEtpZ3BtWi8xTjdaZXZNSTUxWWd3ODlaNDBKQ3BNdERjQUM5NGVx?=
 =?utf-8?B?RC9SSkNjWXoybmYyZnpTWFBrNS85ejhpM2EvejBXNm4xZVhOVFUrcE1kVEN3?=
 =?utf-8?B?Kzh5UVBWeSs4SjVUQ3FzcVY5bFB3SXVBNk1zYUZZVFIxdHAwZW9kcmFzQkFj?=
 =?utf-8?B?bnkzZmVKVUIxeHdMSDBlajFia21MZUlwVG4zS2xEY2ZwYXl3UkZDa0RqbTI5?=
 =?utf-8?B?bzBGNituUDEwNTBKSHVYbDdYS3FBVzFSSjkzTm5DNTRvOVVSL3RsbWhvQzU5?=
 =?utf-8?B?NnhzK0phOW1tT0h6MDBieEV1SEROUEZTREo3KzlSUnMxeExVUmhNeWxhSmdq?=
 =?utf-8?Q?bCizP1fYnEfK9?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9465b98e-a97a-478a-2c30-08df61e17ab5
X-MS-Exchange-CrossTenant-AuthSource: SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 17:15:16.7821 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SY8P300MB0679
Subject: [Buildroot] [PATCH 04/10] package/gstreamer1/gst1-plugins-bad:
 security bump to version 1.28.10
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

Fixes the following vulnerabilities:

- CVE-2026-125674 / GStreamer-SA-2026-0102
- CVE-2026-135215 / GStreamer-SA-2026-0104
- CVE-2026-135217 / GStreamer-SA-2026-0107
- CVE-2026-145196 / GStreamer-SA-2026-0110
- CVE-2026-150138 / GStreamer-SA-2026-0113

For more details, see:
https://gstreamer.freedesktop.org/releases/1.28/index.html#1.28.10
https://gstreamer.freedesktop.org/security/

Signed-off-by: Fengwei Tan <tfx2001@outlook.com>
---
 package/gstreamer1/gst1-plugins-bad/gst1-plugins-bad.hash | 4 ++--
 package/gstreamer1/gst1-plugins-bad/gst1-plugins-bad.mk   | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/package/gstreamer1/gst1-plugins-bad/gst1-plugins-bad.hash b/package/gstreamer1/gst1-plugins-bad/gst1-plugins-bad.hash
index 2c4150f303..2d5da61278 100644
--- a/package/gstreamer1/gst1-plugins-bad/gst1-plugins-bad.hash
+++ b/package/gstreamer1/gst1-plugins-bad/gst1-plugins-bad.hash
@@ -1,3 +1,3 @@
-# From https://gstreamer.freedesktop.org/src/gst-plugins-bad/gst-plugins-bad-1.28.9.tar.xz.sha256sum
-sha256  4a4e0b7bf84f868378c48f143a7ac3a98923b488a5b74f1a35ba46bc3c43f6b1  gst-plugins-bad-1.28.9.tar.xz
+# From https://gstreamer.freedesktop.org/src/gst-plugins-bad/gst-plugins-bad-1.28.10.tar.xz.sha256sum
+sha256  d1f977b31a955f2e4056bf76e4140aedb6514dd4ac6cf827677053b6778b37ae  gst-plugins-bad-1.28.10.tar.xz
 sha256  dc626520dcd53a22f727af3ee42c770e56c97a64fe3adb063799d8ab032fe551  COPYING
diff --git a/package/gstreamer1/gst1-plugins-bad/gst1-plugins-bad.mk b/package/gstreamer1/gst1-plugins-bad/gst1-plugins-bad.mk
index ec96a2a1cf..c6d1957cec 100644
--- a/package/gstreamer1/gst1-plugins-bad/gst1-plugins-bad.mk
+++ b/package/gstreamer1/gst1-plugins-bad/gst1-plugins-bad.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-GST1_PLUGINS_BAD_VERSION = 1.28.9
+GST1_PLUGINS_BAD_VERSION = 1.28.10
 GST1_PLUGINS_BAD_SOURCE = gst-plugins-bad-$(GST1_PLUGINS_BAD_VERSION).tar.xz
 GST1_PLUGINS_BAD_SITE = https://gstreamer.freedesktop.org/src/gst-plugins-bad
 GST1_PLUGINS_BAD_INSTALL_STAGING = YES

-- 
2.56.1
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
