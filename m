Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B3ED606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 12:46:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=fMocusO7;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=MxehC8G8
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2C96A805CF;
	Mon, 28 Dec 2026 12:46:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UbIvZaoRWg47; Mon, 28 Dec 2026 12:46:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 6C03F80C3D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798461992;
	b=MNBG5FvN62AOeikZ6DLSoJ6p1MSeEwANncbBbSEfLT/7nJHAEZTQ1eYXLwMy6HxdLr/E
	 EZBY/FL2c1OOPSS5pMkPneZXCC5b/tJLeRdtFelvq2nc07lbLsfeaL2Jfx5737VgbXNcu
	 GaSCon6PWE11882vpEI4g3dlSiRA5ghSUmTHqeJ4dspZItEBoYeyPDLbQA33S31pTF88i
	 uB6i1rBdN29fPK3aFvTDllZ/YWCmGc13aqD3TFqOLHGKwVUYuxD/h4+qYPpm3OmfIQ1Ev
	 TX2xpA3XASaVR5INoCVK/zTSwjh+Fdt+rPlgZthMSTAH7gEMCFkDKSxCpcgu4t85bNQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798461992;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:
	 X-ClientProxiedBy:X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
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
	bh=U1mAFAeVyRroCN2MwB8+Th2l4iHwk9Wsmz9TbWxmo08=;
	b=L3By/1xpWQ3d2gUERXc+pKEONsMm1K4epR87DoxRhI4GA5dX2gX5oaipdoOQt1LodrGL
	 Jr0gdWNsadwpC6SDbFqdwuFGGvXpPOB6IWGdm75RVE9tMFnsJns6Hjwp84V79+0WJMynU
	 BOlphf9Vxl7fVmzrDdCaTLwC0jaB4ena+932kJhkvndSEttrlcaYPOFWE2lf3/y/jR6o8
	 zekH0B+65kzF9Bh7/Gi/dRcthEWd7wJ7zAPkinwFqWrMkzBF2fh8bW/Df3ethLpNeSIg1
	 mj4XgyuPdUG/Gj2sV9JhoU8Y/7CKoq25m21AB3TNCrYcboT6NtcRXRspypQSg3e7zNg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798461992;
	bh=U1mAFAeVyRroCN2MwB8+Th2l4iHwk9Wsmz9TbWxmo08=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=fMocusO7y15ekg7gK41Z4wpkSvn1iY3G5QIe9QO2sDf4y/tUnNOYHQCLoxSsII5LD
	 PcOXwLhyoT+NkA3FPS4h4NbQIqPghbeyP6yFqOaEAl+RKPInRr3N3QsKxV/vPX8tbJ
	 q49oyB/IawIvkZn70UnLVkv1rEiL2q7RgoSqkHj2Z51SDGNqT0QLgqgZHVU5dgTIvL
	 3rRllfD6RamTLocej+7yT3nlbmtUv+bIc/l0l+q1gW3B8KzYeuFa96IChePPB3vUIS
	 uRBP9pQAP5mwRVbf4UwbIoz6eVW1uGMzCCQzGuPplw8OZv6G4tlLfiJOjeqHflRqIO
	 g9fEHPPhDHMFw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6C03F80C3D;
	Mon, 28 Dec 2026 12:46:32 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id D0D8A49E
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 12:46:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B5D0E40573
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 12:46:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WjryKzSC4k69 for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 12:46:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 7F4274047C
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:d40d::"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:111:f403:d40d::;
 helo=sy8pr01cu002.outbound.protection.outlook.com;
 envelope-from=tfx2001@outlook.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256
 header.s=selector1 header.b=MxehC8G8
Received: from SY8PR01CU002.outbound.protection.outlook.com
 (mail-australiaeastazolkn190100000.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:d40d::])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7F4274047C
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 12:46:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Z7kgaD6EAxf9AWZZI76Auhsf4b5Zx+Sww5YQRi1LOVY=;
 b=MxehC8G8Z2077dTUM+jgnIRxI4HslefuxdRMrDFAHH2H2EYsHuEsp2agYpw5xlXJ+jA9DP9FY3ONt+fHzS/Oyce0WSgVcdSU0KN1rklRwNG9YEkW6NZtH82Sc3vQLn7HrnT+/iXKG7R7/XwNZ/9WY6Wc00dmhEbDnQ+Es/+DRhOjG6sY/EzWPnLk1EElOT0zzieIwRUrNCb8SP+709icCm+YkJlyJbMB/jl1tIEZhB54jAnbgVGZX/C/Ztt9tJ5+AtYVMDgTHJK0KldAvUxUrgZLvBm0SE+KE6wwWl4uWpwxJBtA0hxaNTxlqJ8yNtMwnXWYUnzzom6NkQJ9JWUAYQ==
Received: from SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:261::8) by
 ME0P300MB0767.AUSP300.PROD.OUTLOOK.COM (2603:10c6:220:22e::6) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.14; Mon, 28 Dec 2026 12:46:20 +0000
Received: from SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 ([fe80::338a:60df:663b:c222]) by SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 ([fe80::338a:60df:663b:c222%3]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 12:46:20 +0000
From: Fengwei Tan <tfx2001@outlook.com>
To: buildroot@buildroot.org
Cc: Chris Packham <judge.packham@gmail.com>,
 Eric Le Bihan <eric.le.bihan.dev@free.fr>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Fengwei Tan <tfx2001@outlook.com>
Date: Mon, 28 Dec 2026 20:45:51 +0800
Message-ID: <SY8P300MB00412A5E8436454063E3AB8DB522A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
X-Mailer: git-send-email 2.98.0
X-ClientProxiedBy: TP0P295CA0040.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:910:4::13) To SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 (2603:10c6:10:261::8)
X-Microsoft-Original-Message-ID: <20261228-bump-gst-shark-v2-1-6b956b2b3371@outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SY8P300MB0041:EE_|ME0P300MB0767:EE_
X-MS-Office365-Filtering-Correlation-Id: be9d363a-7fdd-4927-42f5-08df64e0921b
X-Microsoft-Antispam: BCL:0;
 ARA:14566002|15080799012|23021999003|5072599009|5062599005|22091999003|6090799003|24121999003|41001999006|51005399006|261223233016899003|260925184616899003|12121999013|24021099003|8060799015|25010399006|19110799012|26121999007|3412199025|4302099013|26104999009|440099028|10035399007|1602099012|40105399003|1710799026;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?blZtemhIOVFBZkdCTktsQ3V5M1VQU0JXVGNteW1WZUxmMHVzR2hZNXR3RFRW?=
 =?utf-8?B?dklxMktvdG83TVdOY216dElDUUh4UGF6SUY0UzdhRGs2aGZvYjIrZHdDbEJk?=
 =?utf-8?B?MkZZZVdFVEpQdmpYZjlUMUkybW83S3d5ekdyM3VZUVc0bnBGcS9lVmwrR3RE?=
 =?utf-8?B?RmxsUjd1YjhvWmdBZEdtaWVEZWpLZUtEV0JBSDFsZEtHUU52SVV6RUNlYS9o?=
 =?utf-8?B?QmN0TTI5NzJtNEx1RWFpcXFYSnA5bXoxUyt5cHE0WjU4ckpMc2owdzBaMzhy?=
 =?utf-8?B?dzJJY0xiSE0rMTVnRzlueHUvOFQ3bURGUEJwK2RyOFRrZXd5bUFwaWxXVm80?=
 =?utf-8?B?elJzS08xSUpFcHU3K3FXUFFDUXJoVGIrZjNuUTJuL09DSVNpT29zYVY3QUVy?=
 =?utf-8?B?aC94V01sa1VjcmdGeSt1T2hBSWlLUWN0V0orSkU2aGJFVlZpUEVudHFMTHBV?=
 =?utf-8?B?d1FvK1RDdlkxaVh1RjRDU0I2NjlEVERaSmhxMnY1TGhmSTZQcitjT1VMVmY1?=
 =?utf-8?B?ZVNQdXBCZnpNeTZmVGVhTXYxNzZVT0Fxd0JPWE1lb0Y5bHVQSWtEMW9adTFO?=
 =?utf-8?B?eTI5elBWdGdva2NvWVdIUUJka3VucEsrNzZ0bHBuTTZFTk5hMkc5Um41L0l0?=
 =?utf-8?B?aHl6U3AvZkxkWWlXTUZSUHR4TnVkcWcwc3BPVEw0QnB1Um45dXJhalBGKzBv?=
 =?utf-8?B?d3JIVFNESjRORTlkUHIrY2tLLy9rbVVIbGVvWFIyZDdKaFlQZVZVbFluYjVh?=
 =?utf-8?B?WmlNWkZLM25nRFp3RFJvU3MxK2ZOY3NxYm1oR1hrVEI5bkM2c243UklpOWhY?=
 =?utf-8?B?QWVDSUV6eEx6dEUxMHFDdEJSNWdjdWc0T3lRNnpGdW50cWlubWVVSmtMeW1N?=
 =?utf-8?B?amxxRDhTQWxKSnJFSVBWNzlUZGlTUTkzNlI2VUN4VzFYaWlxYmdPNFJrSnNx?=
 =?utf-8?B?NEFhL2hvc1JWam4zd1BqVVZzTVF3bWpqQk51SUdNT2ZwQU92aGlQZ3pjZlgv?=
 =?utf-8?B?c1cyVituSkJPM3FUK2VMTGRST1BoKzJOR3BPemhmMTFoa2l0dUR0RHhNY1Jz?=
 =?utf-8?B?ekMyeHY0S3d1U2hTbC9ZMzFJeS9mUkI2VFBpNmVHVXBFY3c0bUFkOHFjbXZ5?=
 =?utf-8?B?UjFpbWJPR0RkZzYzNm5jVnFBRTE0aG43VXpIQS9CMHJiK1RFTndYejBlWS81?=
 =?utf-8?B?WlZ1c0ZkZXZGejV6R3padCt5eU9HMVdoMklUdElQbm9GUmNkaFFpZVpXamtt?=
 =?utf-8?B?Vk9zT3Jmc2tjdTJ0ODlBOXNpaVc4SGxGaytrb0RQd21kd0xqVFpycEZxOHBa?=
 =?utf-8?B?NWk3NVliTkxwbS94VXRENnVYbEVZcU12UHp1WWNhTnQwWERjVE9ORGZCc0p5?=
 =?utf-8?B?TE91OFoxNExPNGdkekFUellQUTNCWGx2dHJ5dTNIMkNXUEtzN05CY2EyVHRY?=
 =?utf-8?B?cC9tK1ZaYlpKQWphYnBHRHFZQmlOUngvQVREVUVGZ1g5ZTltT1VGVDRZaGdZ?=
 =?utf-8?B?SjRIaHJScVBFbXMrZWFLZXJ3R3ZIaGZ5TkNlZmhScURlTG1ScW04cWlKbnRu?=
 =?utf-8?B?cVNlSUpzMm01T2czUnBZQWFvbWZCRC9xcStlcTN6RTIySlRsRFZHOEwvZXdM?=
 =?utf-8?B?bXZoSzhXTzRDUE0yL3NXejdJYXJZOWc9PQ==?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TzJxeDEvT0hPSHNZM1JBZGpmeGJKY29ZbzBxTXQ0QU04VVJaV25PQzl5bUZS?=
 =?utf-8?B?U0RGNURMRmpJelJBbFhDVGZzSkdFU0hDa0F0SXQ0UlFDMngyWDRab2dkRXUy?=
 =?utf-8?B?TE9ZYVUyVzFGY3JGa3FQeUQvQ3RBYTg2VGdpTEVLaVBrTFVDUUE3Q2xqeEV5?=
 =?utf-8?B?VEZPdWN2bXFkSm15WGc2UlYrWE9VdGhQMWFwdEROV08xS1BMbDdRZjZlalV3?=
 =?utf-8?B?ZmpyU3Bhc3ZJaWJpeXBIMGlSSXgrTk9lR3dhKzJOWjFseER4cmJwNHFNZnpB?=
 =?utf-8?B?elZXclpUUWU5QURldE5STHVvK1ZwR0RUNHJ1YkMxRU5ZVysxOVEyNTF5QzVR?=
 =?utf-8?B?cFlFenR3Q0U3aFJvdmFwOGdHVzYyUEhHL0ZmNzZoTXd0dDFKNXpmNlhsL1Rl?=
 =?utf-8?B?bFlNRFY3U2tkODJjbG5wZVFkQ0lLOUdoZFdOUnZJVS8weHdpSW1TcFNFTHYx?=
 =?utf-8?B?RWVRMllhNlFaWUVUQTc4bTExZGtzUzR1RnFJOXBxNEU5SnZJbUwvQ2MvRmN2?=
 =?utf-8?B?RXNLeVRyTS9XR04wWHpFeFphVWhQaldNZnQrQVlQbXVVajZGVXdxT0I2TmpF?=
 =?utf-8?B?U2dEMjk2MjdXUmtHZVRFZW1DdFBDYUdUYU10TC8yTnBWRG5pdEdLQzM3K3Mz?=
 =?utf-8?B?RXQ1czF0dWpsWFdsL0Iza3JXUHNma2xXbWVLb1RUa1VEbTNUOXV4UFpTeGdH?=
 =?utf-8?B?d2tDQXJkaWpGeWc5dC9QQ2wveTZPOW4rU3dkWDZpSHhnUW4yeHdDM0dDOTFS?=
 =?utf-8?B?Rm9vOTAyTmUwV3VhMUJCZ29WY1BYWEFaVEQ0cEJoN1Z0bGpKNWp6eVp1cXJa?=
 =?utf-8?B?WnFCR0xLd0RWbEJyaitvSzFxSGdKZkd3ZTFueVlzVkM2cVJwZ3hQa2lSa1hi?=
 =?utf-8?B?TWxSUHNpZjdYRVFuRklDWVZIUndpRGJFSHM1YithKzJieCtnN2lMdStBVVpP?=
 =?utf-8?B?OWFYc1lyMzE5dXpMVjgybytCdE5RWisrV2VHa2V3bkk4alJWYnBqOG9UN09m?=
 =?utf-8?B?T2RoM0RvQmNubUo5eEo3L2g2Y0Z1YUdJTXdVS3QvVjl1Y3ExYk1aZFRtaElC?=
 =?utf-8?B?R211ZHVPVGRZbC83cS8rUjI3N01PMDNmNDBSbkpZY3dPbzZvSC8yd3NObUtN?=
 =?utf-8?B?VU5LR3JLbjkwTHQvQnJSU0pqMG1zUCtsdGtuRWhjRUVWQ29xZlhTUFN0dkJn?=
 =?utf-8?B?NldMd2dBS0MwQi9pWitjOGZwWjM2eWwxczdpWkpIaHcxbkVRaGFLOVlvUWxi?=
 =?utf-8?B?Z3RlZ0k0dy80STlWemhYajFFNmJ5MHdxYlV1SEFwbUthOW5YclZLRWY2ZGFo?=
 =?utf-8?B?aWxLY2t2QVVvQlF5TTJaQWttd3ZWVmNITzZ6TG82bFhyZXNlWHVSdkNUbmNm?=
 =?utf-8?B?NjBjMDNIcC9BanRpSXZtTzA0K0h1Y3hTcStnc3RHQlVGWmFPUE1sVVhjeTc0?=
 =?utf-8?B?Y05QNkk0U1NHUUhucThWUkNnUDhnYTdtNnlNVzl4bXZIdld2aHRuaHFaSyta?=
 =?utf-8?B?Skordm0vMDhBYmwweHh6ai9DWVNxdjJIYmkwVXBSQjl6Q0tWS0hNVHZ5YmQv?=
 =?utf-8?B?Q2d4SzJRRVY3cWFNUm9zbXN3UldGNW1XUjdidDU0M3FweExLeXdXTHB3UG9O?=
 =?utf-8?B?SG1vRjVSSU9FTjU4M20zM05yK3F4d3hibUNpby94RnJLNzYrYnJvL1lPYitj?=
 =?utf-8?B?WFVpamo3N1BML3hNbjkxeGZnd0MrckM4OUdMRHZISFZtQWs4K1VZSnp6Mm1G?=
 =?utf-8?B?SlN4VGtEYkwvQ2Rid3h5eVllcTFmUElnS0dnQitNY2haQWkxRXdGc1czMjFQ?=
 =?utf-8?Q?w2LdKV9dkhz3TUi/26zd6D6L19W/l/CCSJ0mk=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: be9d363a-7fdd-4927-42f5-08df64e0921b
X-MS-Exchange-CrossTenant-AuthSource: SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 12:46:19.9636 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ME0P300MB0767
Subject: [Buildroot] [PATCH v2 1/3] package/gstreamer1/gst1-shark: switch to
 meson-package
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Switch to meson-package to match the other GStreamer packages.

Add a patch to drop unnecessary dependency on libxml2 in Meson build.

Signed-off-by: Fengwei Tan <tfx2001@outlook.com>
---
Changes in v2:
- Split the download method change into a separate patch (suggested by Thomas)
- Link to v1: https://patch.msgid.link/SY8P300MB00412DD422D8BD36E975CD4BB522A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
---
 ...ssary-dependency-on-libxml2-in-meson.buil.patch | 37 ++++++++++++++++++++++
 package/gstreamer1/gst1-shark/gst1-shark.mk        |  8 +++--
 2 files changed, 42 insertions(+), 3 deletions(-)

diff --git a/package/gstreamer1/gst1-shark/0001-Drop-unnecessary-dependency-on-libxml2-in-meson.buil.patch b/package/gstreamer1/gst1-shark/0001-Drop-unnecessary-dependency-on-libxml2-in-meson.buil.patch
new file mode 100644
index 0000000000..7f6cc24729
--- /dev/null
+++ b/package/gstreamer1/gst1-shark/0001-Drop-unnecessary-dependency-on-libxml2-in-meson.buil.patch
@@ -0,0 +1,37 @@
+From 7cf3db599e7682ff9c1c6f318981f4343aa99e27 Mon Sep 17 00:00:00 2001
+From: Fengwei Tan <tfx2001@outlook.com>
+Date: Mon, 28 Dec 2026 16:36:04 +0800
+Subject: [PATCH] Drop unnecessary dependency on libxml2 in meson.build
+
+Upstream: https://github.com/RidgeRun/gst-shark/pull/132
+Signed-off-by: Fengwei Tan <tfx2001@outlook.com>
+---
+ meson.build | 5 ++---
+ 1 file changed, 2 insertions(+), 3 deletions(-)
+
+diff --git a/meson.build b/meson.build
+index d4fd83f..6efb237 100644
+--- a/meson.build
++++ b/meson.build
+@@ -43,16 +43,15 @@ configinc = include_directories('.')
+ glib_dep      = dependency('glib-2.0',           version : '>=2.44.0', required : true)
+ gst_dep       = dependency('gstreamer-1.0',      version : '>=1.8.1', required : true)
+ gst_base_dep  = dependency('gstreamer-base-1.0', version : '>=1.0.0', required : true)
+-xmllib_dep    = dependency('libxml-2.0',         version : '>=1.0.0', required : true)
+ gio_dep       = dependency('gio-2.0',            version : '>=1.0.0', required : true)
+ gst_check_dep = dependency('gstreamer-check-1.0',version : '>=1.0.5', required : false)
+ gvc_dep       = dependency('libgvc',             version : '>=2.38', required : get_option('enable-plotting'))
+ 
+ ## Dependencies
+ # Define gst shark lib main dependencies
+-gst_shark_deps = [glib_dep, xmllib_dep, gst_dep, gio_dep, gvc_dep]
++gst_shark_deps = [glib_dep, gst_dep, gio_dep, gvc_dep]
+ # Define gst shark tracer main dependencies
+-gst_shark_tracers_deps = [glib_dep, xmllib_dep, gst_dep, gvc_dep]
++gst_shark_tracers_deps = [glib_dep, gst_dep, gvc_dep]
+ # Define test main dependencies
+ test_gst_shark_deps = [gst_base_dep, gst_check_dep, gst_dep, glib_dep]
+ 
+-- 
+2.98.0
+
diff --git a/package/gstreamer1/gst1-shark/gst1-shark.mk b/package/gstreamer1/gst1-shark/gst1-shark.mk
index a059d41cb8..f1e0e951c0 100644
--- a/package/gstreamer1/gst1-shark/gst1-shark.mk
+++ b/package/gstreamer1/gst1-shark/gst1-shark.mk
@@ -12,8 +12,10 @@ GST1_SHARK_GIT_SUBMODULES = YES
 GST1_SHARK_LICENSE = LGPL-2.1+
 GST1_SHARK_LICENSE_FILES = COPYING
 
-GST1_SHARK_AUTORECONF = YES
 GST1_SHARK_DEPENDENCIES = host-pkgconf gstreamer1 gst1-plugins-base
-GST1_SHARK_CONF_OPTS = --disable-graphviz
+GST1_SHARK_CONF_OPTS = \
+	-Denable-plotting=disabled \
+	-Denable-docs=false \
+	-Denable-tests=false
 
-$(eval $(autotools-package))
+$(eval $(meson-package))

-- 
2.98.0
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
