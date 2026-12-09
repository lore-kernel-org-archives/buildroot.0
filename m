Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B006D606A31D
	for <buildroot@archiver.kernel.org>; Wed,  9 Dec 2026 13:53:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=pie/szly;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jOjC+hiK
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 84C5880AA6;
	Wed,  9 Dec 2026 13:53:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WPyJYQpmbEUD; Wed,  9 Dec 2026 13:53:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A439180974
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796824395;
	b=Hf7Hm+afy63huEtk3xIjTFiS8NwUr5MVJvrx/druLMs4uHRY5APXNGY+CCt2uEqYJ467
	 CdTFT8+810P1aB4/wVtnCwLdRrn8QcelntkNiQo0Ij1DKOWJZ/9Dagt4uoP85dZp5/TCN
	 4jQI3DnHJJ+3MEss5TVfN1CZ2GhGVvKZcc2OtJVqG7LqVrPFniQh0tPw/Xlwvh3byn6Yp
	 LTPKfvxK84An8d75s6Y47+wEiz88FNiA5H/ziIL1IOz8UW4fP7c0//GdWvaLz4dfuklyW
	 oGGuRBxiZ17su6f7i3GxHnkturk6xSBjqLj+X5KDUOrkHxheURXomxnSpMe2LN9L+UA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796824395;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=V04ZcRnMOdJLE4ffWTLNxUiSvQD0MbvwA0s1q5OeS24=;
	b=UlPAeTuNnpsN0WQH0Cpemu82EUibDQkbbtP9TEW+QzDGKC2our2focN1UmUmdqvndkf9
	 Rcdiy8q8w0Kijvs0WxxZvREicCufSX9klYR1iItBrJls+eaAPBK3EKmlY3p8NOhaTb3Kn
	 iyrj8p1R894JAnHi7JvfnphRlv/mraBKvl5xbgzVrouFiU604Uwu/DnnCfmskpfvaiIus
	 s9CJj44ph1i53TzU3AC6KTYEx/anl4gp1s60b6q1bh+dwaLPZ3zQA+Lr6Khcfw063VmoM
	 qWpzCzJIPPdp5qie+VSlhIbZVUH16OivBaQ2PidYRQOW8E+PGkFMTXbGwYw42lPMJeA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796824395;
	bh=V04ZcRnMOdJLE4ffWTLNxUiSvQD0MbvwA0s1q5OeS24=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=pie/szlyZa8IXNrSG+Vasz46p4lW+Fyofn4ANKEEgTuCcse5O4/YvHWE1jVYeOMll
	 EX0MrdQYHVByfGMHQjeU8NvW2yz2M1uQ6fW4K/2XAtwXMYu9en5FgBDqvHjNupPsQH
	 Ev7OCAAPvEYhk4NmrZVLCUCLScUw/v3t8P8Yzj/sFMeyuIQoNqNB0EPsNYwcv4QJr9
	 NsQcYs3fHYceqVGH7tDo0dvZvDmPwCckojpi+wogYx2U4PRBFcw+/aGuVVyrXXX5Vk
	 uMusZdTc+TJtNrP1r6UqJyP7Iz1mNwMZSEFSnbmpB3cpycAFZSB4D9vWe0bIIy5oCN
	 uVOtktEsOC3DA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A439180974;
	Wed,  9 Dec 2026 13:53:15 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 30D001C6
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 13:53:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 16E8040103
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 13:53:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id k2z8x0lFO2uI for <buildroot@buildroot.org>;
 Wed,  9 Dec 2026 13:53:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 21D0740076
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32f; helo=mail-wm1-x32f.google.com;
 envelope-from=flaviu.nistor@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=jOjC+hiK
Received: from mail-wm1-x32f.google.com (mail-wm1-x32f.google.com
 [IPv6:2a00:1450:4864:20::32f])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 21D0740076
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 13:53:12 +0000 (UTC)
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4bb64c99d2fso8192255e9.3
 for <buildroot@buildroot.org>; Wed, 09 Dec 2026 05:53:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796824391; x=1797429191; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=fUyYp4n8I4eR8Fx6pE8AsGm2rpZdeMQsGilcDVVtNS8=;
 b=jOjC+hiKwSI+uj0uRoNx8xkm0VUWWpFU55e2NOTdPuULOSbR2OnkWFlHn2lEZhVy60
 nCJ8ymu4qwSc1lSwlvSoJ2tSax1bTxYeCzVcmSO8GNFpL8ZyPM/0qyL+J0HAntEWVZun
 p6dYdGT54HYzegsZ3NZqrs/RrEKHYfyx86js23FQ4YhYDgiF//4ksVUiEMTU/6PqnysI
 Tc01fVk8JjATt77GI9Z1FsXsnbAdnwxAUSAsiSZUp/IxlrRx56qfXtpJ7swS4ei//zjg
 UTeH83E+eE8ILEgOGB9PvYSADxgDJXlyFe+yLxyCdjnjJaA7cnYSehADdRkcv40aZwGa
 jciA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796824391; x=1797429191;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fUyYp4n8I4eR8Fx6pE8AsGm2rpZdeMQsGilcDVVtNS8=;
 b=eoixwZoaW/31zXBrfTxVIdxAodZYkgXjY+fOAcl36KrV05awDm2ZDT1mUUnzwcjtSs
 ZVn1KgYXpC77M88ztTON5aHi1N9o4R5YGlVWlsPKdN0QigDcms6yK/lhLPaMPRGBeKwx
 NrpLaVimpwCKVn2KX32Qy5fgiSPM44pEEoExCEsNVYLRQxToMmuC7igoQWHbWCvDEqdS
 1Uv4G07KRKc4zw8SLK54/HaaxWP+XxIpuCl6JqN07SfR7fy3xLA6pwEPS4zx4CqmEGS6
 mmE/xcddHAOCCvERrzTH9ppwdFqVd6TAZo5TJJczKSrqSJOqrhxyyab0RiClIqiyFP30
 hxnw==
X-Gm-Message-State: APuU4Z++m7AlKA2muT3KOIMWdLOGkJMh5v8ZcVPPyN8mD0LzrSNs1hxf
 m+WzIMQloqgwsbYnq/tWYDWKBLgToyfR2z52NZy3gS9TDhQh43U/SBM4AX2csMxl
X-Gm-Gg: AZFdTZdic9oouxZ56Qpud13ydxF60iyDQK6UtRuj17zTmAu+EDXlwPEDL82kJH1p410
 X5GzuEtyMdmh3sOZyB5NClzlyf22c7VBkOdhzzPj9lm11zHbbZq8/fUcytFgWpEKBnSP76/QYHC
 Y8VRvwri0octiqqwNOlqaW59Gpf4DRa7MR4g+9OCmyB3vQUevXxX2WMkvV8DDwOmJ+S9SQts9Lk
 E642JXp19ReKKEzYK3HuxMGABWiOFfg7ks67VSw0H0aRdRsZLlusg1WQx5GexqvQBhh2hdy3S2a
 9zNAxE4yuSRHIM9SCXruFwghhR3OlqmjwDAdyqLSzwqOxraPIKsYrkufjfQ+blIvubUQyGRSt/n
 NXBXjQDB5A6wYiIF/Z7t4/9cLEazrYHrGqEcgXFWX6B//gqFSzwWBC3Tw+dEJMRT1jW9jlmhcl/
 ZEjOdmWehn9HV5BI8E+cRqsLLNue5UyWOd5GlRx5mkVukM1UOCaB7ufIfplIr0Cs9jVqkMRhDbu
 VQyjqQv2ptd7hPf1uG5W6UJ2p62RlGC/1B3yDJODcluxa2/Q2N7CW40v5Tsffnse7B79gFczMm9
 +b1X7zPsC+tqPKbZgkRACwFmw0q8D/bVX1DKkdPntaTBQUu0Ol2ff0c0a1hai/OFsrtq0seVzZK
 0
X-Received: by 2002:a05:600c:4709:b0:4a3:5aee:2c25 with SMTP id
 5b1f17b1804b1-4bc0ed44cdfmr55721055e9.31.1796824390774; 
 Wed, 09 Dec 2026 05:53:10 -0800 (PST)
Received: from flaviu-Aspire-E5-572G.. ([5.15.76.5])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e02e188fb7sm6382076f8f.42.2026.12.09.05.53.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 05:53:10 -0800 (PST)
From: Flaviu Nistor <flaviu.nistor@gmail.com>
To: buildroot@buildroot.org
Cc: Flaviu Nistor <flaviu.nistor@gmail.com>
Date: Wed,  9 Dec 2026 15:53:06 +0200
Message-ID: <20261209135306.40377-1-flaviu.nistor@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] support/testing: add cramjam test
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a simple test case that imports the module and does a simple
compress decompress routine.

Signed-off-by: Flaviu Nistor <flaviu.nistor@gmail.com>
---
 DEVELOPERS                                            |  2 ++
 .../testing/tests/package/sample_python_cramjam.py    |  7 +++++++
 support/testing/tests/package/test_python_cramjam.py  | 11 +++++++++++
 3 files changed, 20 insertions(+)
 create mode 100644 support/testing/tests/package/sample_python_cramjam.py
 create mode 100644 support/testing/tests/package/test_python_cramjam.py

diff --git a/DEVELOPERS b/DEVELOPERS
index cab1bbdf03..0652ad5a58 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -1170,6 +1170,8 @@ F:	support/testing/tests/package/test_python_pyroute2.py
 N:	Flaviu Nistor <flaviu.nistor@gmail.com>
 F:	package/python-cramjam/
 F:	package/python-snappy/
+F:	support/testing/tests/package/test_python_cramjam.py
+F:	support/testing/tests/package/sample_python_cramjam.py
 F:	support/testing/tests/package/test_python_snappy.py
 F:	support/testing/tests/package/sample_python_snappy.py
 
diff --git a/support/testing/tests/package/sample_python_cramjam.py b/support/testing/tests/package/sample_python_cramjam.py
new file mode 100644
index 0000000000..ca02ffdfa2
--- /dev/null
+++ b/support/testing/tests/package/sample_python_cramjam.py
@@ -0,0 +1,7 @@
+import cramjam
+
+payload = b"Buildroot python-cramjam runtime test\n"
+compressed = cramjam.snappy.compress(payload)
+decompressed = cramjam.snappy.decompress(compressed)
+
+assert bytes(decompressed) == payload
diff --git a/support/testing/tests/package/test_python_cramjam.py b/support/testing/tests/package/test_python_cramjam.py
new file mode 100644
index 0000000000..158b2c929e
--- /dev/null
+++ b/support/testing/tests/package/test_python_cramjam.py
@@ -0,0 +1,11 @@
+from tests.package.test_python import TestPythonPackageBase
+
+
+class TestPythonPy3Cramjam(TestPythonPackageBase):
+    __test__ = True
+    config = TestPythonPackageBase.config + \
+        """
+        BR2_PACKAGE_PYTHON3=y
+        BR2_PACKAGE_PYTHON_CRAMJAM=y
+        """
+    sample_scripts = ["tests/package/sample_python_cramjam.py"]
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
