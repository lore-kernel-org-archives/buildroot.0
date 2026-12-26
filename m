Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41B88606A31F
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 20:06:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=pT3QzoVS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=DZ4PXEQp
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5FC0E6069A;
	Sat, 26 Dec 2026 20:06:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nqKywVtLnilq; Sat, 26 Dec 2026 20:06:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 65F60606BB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798315595;
	b=C/9S8bQN498KKXfEo4A0Txj6itiomrVRCEVJyPhzatSCxDWB8n89m3Rz1nrT76oJ9Irb
	 T7OyfVeQD8Af1kB7K7iPp10EfEhTsFSX0Sq/A78S5DVhRmbnJ5yECl6aCCD+VLCrgk4yS
	 in6Y2zcpEvIsle7EmbEPmIBXUvt6SJ6MQZu+RHgE36rAS0+u5CorrJjLpledHriywM2Yh
	 6TNw7aIR5Er1YhrgUHJ/QQiTgRPW9B2MBOhTEkv6zNMz50UcrxQlHQNMTemeLLQr4Ld5W
	 nxmhrIv26TQpLZaxkAHygeql+PBY51W94Zr46v8uX8UU92I1hY6FtcIhT0kboa5F91g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798315595;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=NKuyFFasrtXpa5PL7UBckOGwnNte3J/+PA7zgCeITvk=;
	b=r0EX+8LlNvWqNFIBDMyc8vCXb9lidQHxlEEKf0plbLOUTsTXMi3dHW5ja66jNEXQXfMT
	 NBhJrxV1FYq5A0SeTv0qum227aeuSulOc7/xl3+dYe3BIxpLOvJI52YkLYu/258lHdpco
	 azUU3zAwhnpee+bRlUtCtzR7yA/yyIxz7OJaaf4NAM/VME9mwERb4xR+JD55Cm9lQ1KDY
	 dhf5Mz6nIyQn9mlcW9UyuWUZXSMVhmQaMp5Vrs8ayemOB/QPTmYvlaG72aUU2dAhjB2/+
	 bkBjwxh2soLfyQsDy5OzthUgnqwgopBsajp5xDGzYnB92QgUtKg8n6U/v51S43nXKeA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798315595;
	bh=NKuyFFasrtXpa5PL7UBckOGwnNte3J/+PA7zgCeITvk=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pT3QzoVSYT4Hx8pOhkqDluSMsMJRgLtkEz5+v0q4A5nFfH1aUwnGJOSg0/1jnEFRz
	 Y1ZbGlU/dndk/GvrMV6vc9vR0JdWwKmsydItnNQrXRdep1IUICMCJaI+XjkNBciRc+
	 edHQglXqZxF4XkacHioUB9VI0cSzezvwPxraOQUzB0SG8ROiz9By4hZDIEcFdhOdLT
	 2WLAN4Lx4r/VgQkJlQjgyjkwXxmmHRXdBGohZZWFt/Q874Y7J5/rNZVRIHZqqtCibV
	 tDE4S3dPYtyFqve6SMlI+TuhIPTiJFg0r+KAEjavzWMnr3KgMJOBrU4xaO9uOVHSF9
	 izH4M2Acknxyw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 65F60606BB;
	Sat, 26 Dec 2026 20:06:35 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 99A6543
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:06:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 88B9B40087
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:06:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Lsfk3vxzg82U for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 20:06:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 9043D40082
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=DZ4PXEQp
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 9043D40082
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:06:26 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hY1zx9uwJct6mhY23xJEpe; Sat, 26 Dec 2026 21:06:23 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798315583; bh=4t9k27a4GbMn2N5IhFbSMlA0AqIDnrKBquCMcmv43hU=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=DZ4PXEQpSmhRodqfX0FvoGheaE49R58Id2EDahPVEaKRkNHTjT77lTr76hQ96SdAP
 p2kWnmD/0tA9+5KLRYBMt747RdJO/IqqYYuNCX4wGwSRjaZQp4V0sFfSZUDtBkkyrG
 5MCC+nJZ9G/JZUYRWQevbY8/dGYMgGXdKhKQnfdHTd0UDzMc8NvbIRodoPDotci2tB
 jG3HMIISnacWMo3iVmadkscppDoz0/quNHVO6gwKw6JSSIcxg1Xkve31bi5Ay49RMQ
 dRtglHqAyVKS4Y6sdDdqasZj6BHFF+1SyOzQBv9nhlKGjBt61BwN3Oxcfb4Ki1rd5i
 83RlLfuS1Umvg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org, svromanov@salutedevices.com
In-Reply-To: <20261121180219.3583305-2-angelo.compagnucci@gmail.com>
References: <20231117094429.30820-1-svromanov@salutedevices.com>
 <20261121180219.3583305-1-angelo.compagnucci@gmail.com>
 <20261121180219.3583305-2-angelo.compagnucci@gmail.com>
Message-ID: <179831558318.1338684.2899684430879427247@benettiengineering.com>
Date: Sat, 26 Dec 2026 21:06:23 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfAS1NcERd4kKjF7kctZ0OpZeMmDJMbhKMzq9pV0d7ZXB+pkPyy1zNQbPtU8gLFb58f9Q5FbiwJ1SVKDWq3VGiEinMfIt+7poQlvTDoYLRAPCMS9Np6Gm
 1ZvtPFHdYb7Dh2xdGr4KEyvy3WF/hXEgPVqIY0QBsFGE3QP3vC5XFBS+rZroyNbqa60QeCnJ3qGZgD9/S6eDjVp7/WCh/KWR7wuKVM8lPXuSNNfX6J8Kw267
 aHGuMpouMXJ2SjnXZIrka4y3G6ZgcSnHIwCHDG1FX/K6WUEzEcHv4q5kFAl0dgwxthUIZuxBCCxaFpRbN26n/GXoeqD+r3qBF78pIiBtJKE=
Subject: Re: [Buildroot] [PATCH v3 2/2] package/sysbench: new package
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Angelo and Sergey,

> +        # Short runs, under a second each: the cpu test runs Lua code

The CPU benchmark runs the C loop in src/tests/cpu/sb_cpu.c. Sysbench
finds built-in tests before calling sb_load_lua(), so this run can pass
without executing a Lua script.

I replaced the three comment lines with the following and ran the test
in ARM QEMU. All ten Lua events completed.

        # The cpu and memory tests are built in. Exercise LuaJIT too.
        self.assertRunOk("echo 'function event() assert(jit.version) end' > /tmp/test.lua")
        self.assertRunOk("sysbench --events=10 --time=0 /tmp/test.lua run", timeout=30)

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
