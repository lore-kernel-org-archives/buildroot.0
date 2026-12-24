Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83502606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 17:15:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=dPPBrQse;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=IKxXDfmE
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5EA3180EE1;
	Thu, 24 Dec 2026 17:15:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VoBVk-RLmgIU; Thu, 24 Dec 2026 17:15:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org C467580DFF
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798132536;
	b=cRylecYhNhayc1bbWRJSjECrfCOv7Cd43OFKCS1hMo3WtIhvqrf7dh2BQUY45kWYBMsI
	 UaywqQGwbhmV+XHtaXa7KTqNz6+QOhz3IfuiHDefvYyBbGUZCCn26ub1fcpiiiNTXSpZJ
	 OPdC14tZUcVS586l9bFGFvZH8ATiH8/ZuLRYQNTDNiQNPBv9CiKVtF+FdpNa5TxWwAKaM
	 nxG8mcroxd2ZQh7EONHRQ0Lr7y9RR8j8q5JnjiqdoaHxq5rUiC0PHuqnrLXSLZx0Zi3cP
	 FXd6xSuzXJJPAGE/tOlEnKtRu0LuLm7D9hqGmVt0daKiLldJ8mbdkIeUTbW74+YGBsw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798132536;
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
	bh=9Q81dAv1Ty9XGPjmZgrbF+byPWcoJ1NRPgdf6KpQgE4=;
	b=cwgXxAWS5alMoOA1+7tKqEilTkqR+hv82IdK5SgK28jfD0oZSRbdPlNAZa9zyG/WhXNU
	 wLcg0W6/z/XqqbRt496wM/fzgjTbDIoBn1crf/y58AkuN9icIkHwf/X5tARJVmBaMHo5k
	 wrtNjp/QZiExZhjk1luM3rDWfmM1JL8ILkJk6lJ0xTlsd4wcoys+1wYk0GGi2PoUlqNIJ
	 EpMBcPNL0rKNMgNTYXJVwYxiJ8m/QQ9Y22aJtsra590V9Xq9ZZoqBzA2aluOynHWj0mLt
	 oZL0bjkyCTDogV4myn8xcfg1cUQLLRcko4UJcbuQcUp28Te/yumBuyoDW/X/pzyh7lw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798132536;
	bh=9Q81dAv1Ty9XGPjmZgrbF+byPWcoJ1NRPgdf6KpQgE4=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=dPPBrQseWNqj9kLJ2ElQPqGZpx+nJvoAaZ3+FtZDP5NARlilB5w18r+gX9kikCxPO
	 ZG/tfbmZ77EQ7oCU/8xCzhLjxJpITZri+SHNSuaThMppwML+X5D5yrO+B6zpvrW+Fs
	 BcFRDtH58PAM5ha1/q27FDbc3TFZIcBbmFNNsh3NQ0B6NBntwb2c63xfOllHB+tx52
	 saCLzf1ioauTqMXKH1KdZvqXcqK7GdI7RxlvIuOZlvXQTlOGR/2bxMQbkITZB6ps/J
	 vcSo52dznnvdK2XzJIVDQJL0wgIuep7f3enQv+IC5b/n48LFb13P5qY2VdHoJ/1rKD
	 c7jxPGjz8Ev4w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C467580DFF;
	Thu, 24 Dec 2026 17:15:36 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 9F03075
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 17:15:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 911234019B
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 17:15:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Vh-pKxmqCo3R for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 17:15:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 872304019E
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:d40e::"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:111:f403:d40e::;
 helo=meupr01cu001.outbound.protection.outlook.com;
 envelope-from=tfx2001@outlook.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256
 header.s=selector1 header.b=IKxXDfmE
Received: from MEUPR01CU001.outbound.protection.outlook.com
 (mail-australiasoutheastazolkn190100000.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:d40e::])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 872304019E
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 17:15:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5/nf3wqotBN+4folZ2ke/MIeHUE1Y2y00rYI+IzL0QY=;
 b=IKxXDfmE/xajrRiG7rXAxOHl+x/zy/+PCvHkULXwrI7HmF/u0TbmUfu7LTSPM8mdqZsXcCu/W01Q9Y/a+VtAb+EpJHTmUztT9sKDGReNc9lL+yTj03aN1tOnaTzehneSZlqHBhRYiGK/XsVyr9BDzheheGt11YNwp6SiWLVDGzaIkyiUJBMhmXdu+J6TV8YCaz4m5nrXrvNLgwIl5LqXG8l2n3JBi/YC0bx4w4dA98rFGSUYVnpEnl110EelHvAWHiNZYXCWVTbMzSMvJ57zBsp5om4jaW/pL4MJfxUDPedy6b6tf7NlMDnVUd5sOhoVdEoeWeA+4jOGLJ5g8S1IFw==
Received: from SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:261::8) by
 SY8P300MB0679.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:292::16) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.13; Thu, 24 Dec 2026 17:15:23 +0000
Received: from SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 ([fe80::338a:60df:663b:c222]) by SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 ([fe80::338a:60df:663b:c222%3]) with mapi id 15.21.0755.011; Thu, 24 Dec 2026
 17:15:23 +0000
From: Fengwei Tan <tfx2001@outlook.com>
To: buildroot@buildroot.org
Cc: Fengwei Tan <tfx2001@outlook.com>
Date: Fri, 25 Dec 2026 01:12:06 +0800
Message-ID: <SY8P300MB0041B8EF042645B659732EA8B526A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <SY8P300MB00410BE792418F9833941B43B526A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
References: <SY8P300MB00410BE792418F9833941B43B526A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
X-ClientProxiedBy: TP0P295CA0008.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:910:2::20) To SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 (2603:10c6:10:261::8)
X-Microsoft-Original-Message-ID: <20261225-gstreamer-1-28-10-v1-9-cce02d1837f7@outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SY8P300MB0041:EE_|SY8P300MB0679:EE_
X-MS-Office365-Filtering-Correlation-Id: 49237684-72dd-4b54-868c-08df61e17f10
X-MS-Exchange-SLBlob-MailProps: obhAqMD0nT+6TxoHw5fNkboUl/ASnSn2UH04l3NwpClZDsae/38J91j1oruzOYz6QBPkW+eotWvODg7ggTacZHl7uSri3P/0HpF6qYT4WGNTQsJWf8WmHqiAAJBNLEI4j7SyplTGQtquotPhXEbTY/MCOpAYjEePAae4pl0LAwAxEC5NltsrTSsDSZ38zmmpK9MQQIJjLnwZJ+OTlY1ZK3wSe7sxBd4c5cRDxyWH7w9xOou/veJBiWiCF9FHlG0K5pX2ZXlN6s1ThSrNOsdA8zIbzp+rQ+uwrelOj1N7HlJ4BClvj99KGt7NruOFq/b7+XplorsA2vhX2U313Fhqj2gem4PhRObQZXgXS2MoublPi0wTUWUaIBspES3mnwaoqtHsEb6UiUqXK6bqcr1hQOUNx9g/x6/hlSHByvvv/jblTfZQjpu8HZ1gYoHioAXdpDJpPPImCygzQ8EBxhQWGX4Cjsj3bjDMN2Vs/vWcE/DJ3OoyDgPnK6rWBwCQdKPl89lu7fHPBscyLhQ3Q2b83jaKlHwEwWNyiyiTUuajyCA0SlcXWgymstlV5bYUgoHAMbDur7aaRRr+3UIfvrfXxB9I2kVLKgbOvSWM/V8AaoTBr0udbgwOwWXbDBeBq4LdGfBgSd+AoJ20RlJYQlTNp2SrSdpYzEFjiECjUvf4M0fVC7a2HQaMy1yVow3QrRL3NzDd2gH2xYH8gyQehMi/WIF3oS7YOHAOcDu24Am/ObYAJhvntA+uQyaUge0V92wNfD5UpJYhtrD1NFdkUwGAvau5mNCgvarIkdc95zKKMHfjcj/PTtwDX1v+rEi1t20o
X-Microsoft-Antispam: BCL:0;
 ARA:14566002|51005399006|19110799012|8060799015|25010399006|260925184616899003|41001999006|23021999003|5072599009|22091999003|24121999003|24021099003|15080799012|261223233016899003|6090799003|1602099012|40105399003|26121999007|440099028|3412199025|4302099013|26104999009|10035399007|1710799026;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?cDZYMlR4N01sN2xDVkt6K0llVVVXT3JveC9ZLzJQNyt3bFFYTnpjVmllTmpY?=
 =?utf-8?B?ZlNQT2FFZysyQ1Vrb0J2SDdVL3dWYkZZdm9ZUk5NVFlXLzlRaUxYeUt1TEp2?=
 =?utf-8?B?eDc2MTBhcHNwWVIrNDFHRHFFT2pzSGlaZXlmMFlSUFo2TzNUVVZIcEJSYXcz?=
 =?utf-8?B?TzFwbmg1c1cvOVJxcHBVL3oveFBBQlpiN2taTDQxSWc4NFdlVERWa1JkeG9T?=
 =?utf-8?B?eWFML2t0ancyRkRreEIzT0FwbUdINnBLZzQwdTk2a1ZrQlV4Y3Z3MWlZYTFk?=
 =?utf-8?B?QjBNR2JHcDAyemczcmVTL1grWFo0NGprNHNMSTRxdm9VL3FLUkxSN3pTQXZD?=
 =?utf-8?B?aFg2MitXL01jQWtBTWs5c1JGM3NQdC9EY21VVU1JdTRpV2lwSUd5dEEwYTZL?=
 =?utf-8?B?T2xYanNFTUg3SHp0REpEcmp6STMxUDc1TTZpQWtPKzd0aml4L0RVSU9YN1Vv?=
 =?utf-8?B?WHlrcGNFTmRvZjJ0K1VsamFUMlQxeE1JY1hXVC9ZL1Y5aDZNRE1Wdkkyc1R4?=
 =?utf-8?B?Z3BjZlcySks5QlhSc25yVDArK3JNUmZydmRhalJuRTVCLy9MZExWOVVOOURI?=
 =?utf-8?B?ZXFBQVN5d1lxK0pTUENRSllxOTNJUUd3MUM4UHowVVFObWwvM0FPYkNyMk5z?=
 =?utf-8?B?OU1haUs0YnRCWU1OQ25scjlUbmdneHFFWTlLbmRtOTNONWJmS3E0VmtBTEV5?=
 =?utf-8?B?eEUzQ0srSnFrZDNCeU4zTXE5NXRKZ09nRnNSNzlXNnkvNVB1RlRBTGpFRHdY?=
 =?utf-8?B?YThhbzU3T2gzRExaTmEwOGliUnpBVEN1c2JvN2VZeWFoUlNqblFySTJKTTJ3?=
 =?utf-8?B?NWVPNDMyZjlCY09YcDlqLzFLeTA4c1hteFoySVJNcHRIZ28zK1RvZUJHZFd5?=
 =?utf-8?B?K1FKUXd3VXJNVnlDaXRodHZRRGIzTVB4WkV4VzRzNTUzYzdZb2xGcTVkSVhV?=
 =?utf-8?B?Q2g3TkErbWtVbXN0MG1Bb2V3TSt5bCtzZHdnYXFaSmQ2dEQ3bWt5RnZSbkli?=
 =?utf-8?B?d2RoRkJsYjZPTTQzR0RNaTVoVjkvL3NpNmQxcjE0MWd1dXlJbTFHQWFobmUv?=
 =?utf-8?B?MDdWaStNaUhJdEcrN2pBQjdkMjZuTTJsc3NReWNKeVNJSjhXMHZKQVVhc1VN?=
 =?utf-8?B?alRxT2pLREFJRWlvTmRmQ0Q0UXRmMm0vdTkyQzVTZ096ZXVRamhZNE1oakF0?=
 =?utf-8?B?OHVINGQxdzdYS1dzTkNDeHpoQ3R1blVDTzZ0alJOVFlzamgxVUZRVFo5Qk1a?=
 =?utf-8?B?Z2JoNFVlQ21oVXcyRExWYWxCVU55S2Q2YzlIeFhhRTRjSkUyd1FYSk1wV09S?=
 =?utf-8?B?M2hpRFhvaEtqV1prQ2FKSXJrV1h4Q1NUNDNEaGloSFJSS3R2eFN1bVNEeWtK?=
 =?utf-8?B?L0NSQ2NtVGNWSTFYWDJZY0U4WEVGa1lMN3J3N1RiTTNnSU1KSlJxcjlnbTlO?=
 =?utf-8?B?WlpjU0tpZnVRWFNhYXpIbU9UQTFENGhVWk1kQWlFTjIyeEtkZW10UkxwcFFO?=
 =?utf-8?B?M0crOTNTQ0l1VTkrTnNCQUpLb1lLWUJGK0REMnNGRE54MHlCekhqWlJhdURT?=
 =?utf-8?Q?XbPRRYzO9sP+LthXuExHFeo54=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YlJZUHo1L01PT0hKTWQ1WjMwSDRDVDRwY0M1L3JFM042Q1orSEJ1RmEvem81?=
 =?utf-8?B?Z2NHWmlXVHVaN2toSUsrMGhnOFVQR2grUU5NNFEzSkkwWjF5TmxrQzd4QkdK?=
 =?utf-8?B?OTZ2Q2lsd0VucmQwRU44clQ4UFk5SHpJMzMwWlhMYmRleGRUK2l3aHBKTFFX?=
 =?utf-8?B?T3FpT1JkRHp5eEtvMVIvWVFnRVRHWkFPTUIyV0dKU3o1VG5kWUJ2alRaZC9C?=
 =?utf-8?B?Y1VDL29JZklzSzBPdFVRY1BLcEZ2UDJ3aVRVZElmN3Z4ZldkcWxLcnFMSGFp?=
 =?utf-8?B?U3lxRmFsR1Q3eWxPRnBqblZMbmoycXZkZ3Zkc0tjRlhuOFZoeWVvS0RGbVI2?=
 =?utf-8?B?Mm03UTRyOHR2MndxaXUrYWpWem11Qk15THF6QjBJSXVtZFB0Q0x0V1RjV2RJ?=
 =?utf-8?B?RlFyQWV2dkp2L1VQM2VxSllzWkdMSTRva09XanljVlgvRlV5dkNwbFB1WTZV?=
 =?utf-8?B?dVU5THNDYTFCV3YyZVFQVHd0WkhZUWk4aFdnWjFWVmFaUTNYK1R2eXVnWGRt?=
 =?utf-8?B?RVVWRW1Pd0xHRmhhMnBLOGl2R2VLZ3JkWWZubFFOWk5XeTQvdWg2TVpGYkhR?=
 =?utf-8?B?S3EwTTlSYmNTZXdBdWNNenhxdmNVVU1JMENLRmN3bnBQUmJpTUNUWEhRMmtP?=
 =?utf-8?B?dkQwY1RjakJ0M05NNVpQc3FjMEJQcU04R0V5U2x5VXgzTkU2T0xEKzZPbjBt?=
 =?utf-8?B?RmF2ZlQ0T2ZkeXpJWFBWRnVRTGU0V0dPdWJ2eWxJRDJhT3Q0VG5nZGgySTBY?=
 =?utf-8?B?NEpWWWJzUnlpUmZYT256M29scjRQZ1haakl6ekkxdExtanp3QUV5dG5JMEwv?=
 =?utf-8?B?NTgxUEYvNVZqK20rcUgyUml0QnF5U0c0aWo0WG1NTDUxSlh1dnZPSzBIcmZ4?=
 =?utf-8?B?b0g4MXBMbVJYbTRzb1RJTzBiRVgvN25wUzlhbi9zSEhLUEc0dkFTQWxPdmZ4?=
 =?utf-8?B?UnFLb256eldVQ0x1bkxYa0RWNmtmY3ZSVXBsMGpYWHM1Uzh5dSsyQ1hlNG5h?=
 =?utf-8?B?UzcraEl5c2hTL2xSb1dhcnVQeFZsSW53a3hmbEFZQ1BqR3B2UVN6TnhGS3Bv?=
 =?utf-8?B?VVBRSFpTc2dtd0VBVXVhVGNlcE5Yb09PdjRyL1lLTzZWV3JOdlV2NndKYkVF?=
 =?utf-8?B?NFpwanFDd1hKbzZ5MS9XdFgvblgwaWpNRG5XUjdWNTI2bm94T2VTbXB5dmZV?=
 =?utf-8?B?VXQ0cHE5Sy9OWFBXcTdiOVZHRk9vWVNmMUlLd1NsQTUxZmdkQ1JVb3cxRWRS?=
 =?utf-8?B?MlBqRDFJUXR5NVNtT1Njb0wyWFBySEVUL1NnVENJUm5WMzlGSDRYMU9SQ2Rz?=
 =?utf-8?B?d2gxbjZFdjVVY3J1UGo5UWpRSTZEdDk1QTMxTVRsMWxkK2ZtYmdJVFdJZTdC?=
 =?utf-8?B?WW81U2RxeU5LamYwZWdhZ1Bpa1RuNWVJeC9xMXcxS21POGhGcFhDeUNLV1M2?=
 =?utf-8?B?VTRxZHhsN2NEaUZlZlVJNFZYUWUxalo1YW1JTVZwTkZvbGdtakRGWk5ob3BZ?=
 =?utf-8?B?QnR2TmZwRUxCQVp4V0Vueml0RjlmWTIrMGt2Rm1BRUVxbDU4cVBsRUlPZnE5?=
 =?utf-8?B?d29QR0duQW4xakdmdGVjU2V0c3Uva0NxWXBCRjdudkpBeU1XY0srZUM4SnBB?=
 =?utf-8?B?Smo0R21OOUJNWWVoR013ZlY1NlJvVDhKMWpPL3Y2Y2Nad041cVgzdkJQWTVM?=
 =?utf-8?B?OFJXaUlkd2haRFI2UUxYR0d0RXY0b3hKd1Q4M1RhOHFWVTE3V1pXVTkwYXo0?=
 =?utf-8?B?cURTRm9zTUpwNmhZMHFreFJoWUk4ckROT2dWMnIwaEw3N080VVQ5NkNvU2dH?=
 =?utf-8?B?d0lMN2RWemY1S2F4L1U2aVFFRTdWVFRxeS9pYkJEN0h5a0wvNkJsTHlHOXdC?=
 =?utf-8?Q?nPKYjcEEtvfeP?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 49237684-72dd-4b54-868c-08df61e17f10
X-MS-Exchange-CrossTenant-AuthSource: SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 17:15:23.8731 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SY8P300MB0679
Subject: [Buildroot] [PATCH 09/10] package/gstreamer1/gst1-devtools: bump to
 version 1.28.10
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
 package/gstreamer1/gst1-devtools/gst1-devtools.hash | 4 ++--
 package/gstreamer1/gst1-devtools/gst1-devtools.mk   | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/package/gstreamer1/gst1-devtools/gst1-devtools.hash b/package/gstreamer1/gst1-devtools/gst1-devtools.hash
index e70310ab55..4c756db46d 100644
--- a/package/gstreamer1/gst1-devtools/gst1-devtools.hash
+++ b/package/gstreamer1/gst1-devtools/gst1-devtools.hash
@@ -1,3 +1,3 @@
-# From https://gstreamer.freedesktop.org/src/gst-devtools/gst-devtools-1.28.9.tar.xz.sha256sum
-sha256  cfe8ae964fb394e03fd66b831daba08e0b5d1fb7d8bf047ade351afcb5855eaf  gst-devtools-1.28.9.tar.xz
+# From https://gstreamer.freedesktop.org/src/gst-devtools/gst-devtools-1.28.10.tar.xz.sha256sum
+sha256  9308322b0f14b7dfe843cf6415a21cbc09c3a29dc205d615e24154afe3da6ef3  gst-devtools-1.28.10.tar.xz
 sha256  6095e9ffa777dd22839f7801aa845b31c9ed07f3d6bf8a26dc5d2dec8ccc0ef3  validate/COPYING
diff --git a/package/gstreamer1/gst1-devtools/gst1-devtools.mk b/package/gstreamer1/gst1-devtools/gst1-devtools.mk
index 5572615977..e4476a474a 100644
--- a/package/gstreamer1/gst1-devtools/gst1-devtools.mk
+++ b/package/gstreamer1/gst1-devtools/gst1-devtools.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-GST1_DEVTOOLS_VERSION = 1.28.9
+GST1_DEVTOOLS_VERSION = 1.28.10
 GST1_DEVTOOLS_SOURCE = gst-devtools-$(GST1_DEVTOOLS_VERSION).tar.xz
 GST1_DEVTOOLS_SITE = https://gstreamer.freedesktop.org/src/gst-devtools
 GST1_DEVTOOLS_LICENSE = LGPL-2.1+

-- 
2.56.1
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
