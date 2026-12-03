Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4B1B606A322
	for <buildroot@archiver.kernel.org>; Thu,  3 Dec 2026 05:16:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Dw1htnmz;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YTMIIXzG
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B43B06F5F6;
	Thu,  3 Dec 2026 05:16:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jabncejeC30D; Thu,  3 Dec 2026 05:16:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E45EE6F5BF
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796275014;
	b=dsblO/jbI8b+s5lGheiOVaJqG0ZS100T3/+ikOZNaTFCnDa4/iSO2QuUKAugrSDwiUnt
	 hq8QHi31VrRpegSXp8ewQ9wWljdzHLs3qHX4d1SMDOmQoiCtDRG+4BGgoCrjg3bkryQU+
	 fduVmon9hzk0Y7WSCCkyQpMz5dUyvo5BGbMrI7zwf1+F3nbkpuakZmUGKIoxgvHnjEeoC
	 TEAR4JqwgL6ohe+2paPCegLbGZvHjTumYqkXG0AHexslc5JVkkOI7V/OSRkwzJJUmycBJ
	 ylNgOSpmiqbjK5A0MpTjGuMoIX0aWkbpa1IyUUfNTL6WSL2DHMFQbT/Nt+m2BW0S2Vw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796275014;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=8aMYJcX6I1L4/q0ce/RNCil3BqTEq8dkOphIRpw9Fk0=;
	b=Hu9vcjPs+okWw2uGcE9WBMUCDC+H7Qm/rpsdWqTpH5WkMBNbaREFD+bxy4Zey8dWKSe1
	 5BfSLixYoDaWIlS2Xi7zVftqyzOwXuk+4WruWvAz9F3ob/uAP3gpZH8UckhZVf3kNTOkW
	 RGWZ4OkgKAEBT2IVaKOrN88cgepoyUsiog8VpmBNGcmSjVYUpvwp+i+nJ9HAfPkxeAO1o
	 JNaAvKPJWDKp5ag6If/bzKi4wjNM5YKgqmypVu6r1wuWzJF6WM3HBfhrRsXHsfudqK+J4
	 gdNnz0rOCp88RaLCuqFAe6FktqdzCtTnBMCHo8LRhBUVVMmhe+nRhDXUPStCOVRVM0w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796275014;
	bh=8aMYJcX6I1L4/q0ce/RNCil3BqTEq8dkOphIRpw9Fk0=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=Dw1htnmzZD2My2sKZ0pqeKiBPgESGlkWa8MjcQ5MOMs8p5AC1DivPJxoT3ul1qjde
	 /G1B3UFF8uGv4PU7wB1s+PGzjh/fq5Z85j4KgAuVdBhK6Wc7dHjN+NxpG8HCz85ViC
	 +Hn0J75+20lo6dKDlsH2tWs2CUzMBtMLQ5pZ9Cr1Du13+dlLhAE+aa/0WN/U+YDKCn
	 TC7Tlz21Kg0pC/TrTGKOVApA/8nKYdub8v4M5xpWFe+ouWJte5ykTWTkLNcec9kwwP
	 QmVjL3sDjHI9CM8JK/ahBR63sjlnHgojB6jljhWuO4y/yidn/6TJbpnQYqBnDen86A
	 5bYChHZzzpVSg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E45EE6F5BF;
	Thu,  3 Dec 2026 05:16:53 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 269A1158
 for <buildroot@buildroot.org>; Thu,  3 Dec 2026 05:16:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0B95B40A67
 for <buildroot@buildroot.org>; Thu,  3 Dec 2026 05:16:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OR_grY1rm-MQ for <buildroot@buildroot.org>;
 Thu,  3 Dec 2026 05:16:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 130F840A55
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::22d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::22d; helo=mail-oi1-x22d.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=YTMIIXzG
Received: from mail-oi1-x22d.google.com (mail-oi1-x22d.google.com
 [IPv6:2607:f8b0:4864:20::22d])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 130F840A55
 for <buildroot@buildroot.org>; Thu,  3 Dec 2026 05:16:51 +0000 (UTC)
Received: by mail-oi1-x22d.google.com with SMTP id
 5614622812f47-57728d87699so5687292b6e.2
 for <buildroot@buildroot.org>; Wed, 02 Dec 2026 21:16:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796275011; x=1796879811; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ZgwcdyioTGm8Jx4pXjXfgBEuxHdSSbxCShnsD1Od3h0=;
 b=YTMIIXzGV8Yym92EOI5pHFMkrZLD2ndx0xl4l3E2nGKExOMCyFucmphEqVjD8v7pVn
 qOiUopkLwrwsqUE6cII6cH/GZWrvx1iPu3L5n4OtdxAcFylGeuCS6+0sYut5Tu4/N8Kr
 Gg2HjgJBa9hPSazoTbt/PzNbAzzbFRM8j9eRojbZRWvpADZMqC3tyenEV1bGEAqBg3ag
 wcgW3S/QKgxMZ+lppQb48pVDyKASzCh9UFzvXi3auMpp8TySMW9rD2AXXCjGYZZTl5dX
 fXCILzWTwbOtLcqu2lPyGyhIaDv0yJs6ZmjG/Bq6ReM/gL6Rs7jwkq/elyz4m2WTmezs
 ge1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796275011; x=1796879811;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ZgwcdyioTGm8Jx4pXjXfgBEuxHdSSbxCShnsD1Od3h0=;
 b=yXEkHUWh7VAHeSg03vqBTZ4v8s+Z9B8v/FZmfWNorVsZJIWk/cHuQUU+OivytOLGIs
 LXV+5tzbhahSwVp4Bt//JUUdZJDD6l0nuW43f5xXvxD63jWv+GYzApivi7SOQSuI97r3
 UmPLyVu51EjLQV9vIUX7rs2M7lwt6399It050mkKusuM7boBpRVkYQDc/zT0rD7lUnAL
 evTP/Zx2fVbXZbJw/7dvHYpOuhTkUUAEcHFz84bSlX7L3I4rYt9jneEuFcOp1+dFMAUn
 WoQxxH9Ng/7EYpN6uYnCqHBkqJFS1RtRVFSqaC49E3j/pIg+WnW+N9VY6E5SbaQBjVw/
 FLcg==
X-Gm-Message-State: APuU4Z8rj/NvudlPahyHQVgSf58vSltRiFnCUVvoX1KHkkHHfnEF9rdF
 B8WhqR50EXqIhvDk8nhW4trvFnuOERMWzF6dsrTCYWS9n4CPM1pdLHqMDKMdJPVo
X-Gm-Gg: AZFdTZcHWJfpPhi6z79S34665ASg5Qd741QAZ85QlEtK1E4pGGwdS+w46YkeGVBePPR
 92R8iOdOynHW2c28mMtZo5v8bXs64b64gaKCvkYoO9lWukjLhNS2CEUWcpv2DsHQqVOTmoYvguq
 /LU6javxm4HT1U2kud5X9LGrZHilTghnqmU939FybStdDn61rM7hY+8tLyBLr66BNOX691pFEwO
 WavHsDM2Q6VzB1IyuV1OxEno2MCBh45MTQQHj3b+KEt6925N1pcXWpPwH7Kj749Pjfwa15eiinW
 btmgm4yxCoDSZmigKMGLxSQ6dcLSI8lg9h7/IIffFHQ+N8luqf6S60bsErWvCxSKxgtHy1g8cXQ
 esWKWcuFQwbXFjECc9baOeLcAtf4D25HRV3/OKgdbRvpKzJo5PGnWRv5sZE60Oaqv2MVLmCrcWm
 nUBguhNSY0j3oyEQS/Svv5HGyIaxZv72nZSuf9gmHzSeIPKJupkk/W+YOyQwhtNiw7jIL7CbblG
 CQUvq1bunWqvYMhSYhmRmfY65fFbcLhPRJqsw0tJcypkUBICDikF8IQ58uR40cKPsHKGk9Wdp6b
 ndWLkT1N8A2d/OtuNjQjxBA22PPBuAbDeRIBZ8iMqiGAQCQe00q8LAkAbJmvEVRIxQr24FcQl8J
 f1mEoPWgSv/XoVYG6JqQIzLi1LqUaVvSyEhCkcyUWjQeR6W3zBnhO25YaUUhrGSwh7mDket1Bh1
 invWME/kPcXvhWjxCR7pSHM6diy/DgmBGIpnNkhxBh8SZKAFDIKbb2lEXuw2I88n0tlsZ7x+oJB
 6g=
X-Received: by 2002:a05:6808:16a7:b0:567:c40e:c79e with SMTP id
 5614622812f47-57a0a7199a1mr40117461b6e.24.1796275010658; 
 Wed, 02 Dec 2026 21:16:50 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc60891cf6sm40278393fac.13.2026.12.02.21.16.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 21:16:50 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Wed,  2 Dec 2026 22:16:40 -0700
Message-ID: <20261203051641.2638676-1-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 1/2] package/python-charset-normalizer: add
 missing unicodedata dependency
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: James Hilliard <james.hilliard1@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

charset_normalizer.utils imports unicodedata at runtime. Select the
module so that importing charset_normalizer also works when it would
otherwise be disabled in the target Python interpreter.

Fixes: 88a8565de08c ("package/python-charset-normalizer: new package")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes v1 -> v2:
  - Split the runtime dependency fix from the version bump for backporting.
---
 package/python-charset-normalizer/Config.in | 1 +
 1 file changed, 1 insertion(+)

diff --git a/package/python-charset-normalizer/Config.in b/package/python-charset-normalizer/Config.in
index 3b01357167..52d3897745 100644
--- a/package/python-charset-normalizer/Config.in
+++ b/package/python-charset-normalizer/Config.in
@@ -1,5 +1,6 @@
 config BR2_PACKAGE_PYTHON_CHARSET_NORMALIZER
 	bool "python-charset-normalizer"
+	select BR2_PACKAGE_PYTHON3_UNICODEDATA
 	help
 	  The Real First Universal Charset Detector. Open, modern and
 	  actively maintained alternative to Chardet.
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
