Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD442606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 20:22:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Iyf/m2yx;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=GCl+c0mW
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 822AA60648;
	Sat, 26 Dec 2026 20:22:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 43nOwoA458Gc; Sat, 26 Dec 2026 20:22:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 92D786060C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798316563;
	b=riHyWA9rNpXGpvaeI98hOAo8bIFsKQiJCmWEXEKGuXevxkREiHD9iR5zADBpunJHODTY
	 cqMSbjfkHH0hY0jSVAQ4uYn9oWe3vd9TRObUoE15Zc9S1CrHjZGURj5T1SObYdZ88U8An
	 DUV+I76IhwFahJ647W7ySem7AnUhfZrSCdAX4wlehT+u9RWSejunbzDBomWj9J3//+0Tv
	 gIRXy4v1grQQ+Dj39dO/zhfkN0vxdA+82WdrMESdzIgzEemy1SmNUMy/tqe0l5Ccv9EKG
	 gOk2l4CiMY0/uU3RD0QFb14UCZ6/TFVB0sxczbbJi46wwi84W99CRvd8pBkZPUMyGIA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798316563;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-Id:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=70KuIwa5C26cV/TxKzlJUO0CIYBCJyj5inZA7GKpXoc=;
	b=rJcgO1tgbC+Crm6b2+G5IefSVsQzg0RfGHFi0StDFIfoP+IhaRV8bINRZC2SYLxcrka3
	 V0SV4Mci8BeJk9/l3mYlchlFubF4j1TpgrX0cqog0BRnHpOrBEnPakhLrxuFdGE6OUXro
	 ubQ/OqxckVTLuhzutsLfzGrlABNV6N+hRTVipgmZYdvzLqp1Ek6wMJVEJD/kmlxUxyfPi
	 5Lg2jVXLkyI4i/T++CqKFI4iumpNnmIu70IAKAzkEZIOKJY44ajN270ILFBaNIL5TIyHa
	 ezc6039mvN8Wydnp1DjhBCnsMomDASM1gIeT/VTtx/EcyUXc2h1yINlHcbx9TFIFnHQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798316563;
	bh=70KuIwa5C26cV/TxKzlJUO0CIYBCJyj5inZA7GKpXoc=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=Iyf/m2yxAL+niq+ZHE+/fc7KgQhduifnX8UyCiCLnsuu2cfMxrXaPtLNDUtW2xNTK
	 aIg8HcGVpDdfZBbsoaxcNwILREeFADVpXayqVoqGGGVn1pFK9wAPVzlahVnYN9EhVP
	 Gp64l18I90krPBZqOp8QVa1/o2K0q+cHjQihFjM9J0hGNYAWVDcRn7lXM5duKfSQV3
	 ufZH39amqIJG/CXAuRiyN8wm6Y+o6jgN4yUXW7cipkAKODEWha7jaaCoUBQs8IfLXR
	 KOWu/BYlKjOzQ9W9At8bjTDTIlAcrhHJgSpjI3JMhU4zrC9vlzMklsDL9xO6S+mupo
	 9CO/4FPHHlQqQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 92D786060C;
	Sat, 26 Dec 2026 20:22:43 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 4E087266
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:22:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3F86F400AA
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:22:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JpEeejXTEJtW for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 20:22:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 2A41F40087
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::52d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::52d; helo=mail-ed1-x52d.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=googlemail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com
 header.a=rsa-sha256 header.s=20260707 header.b=GCl+c0mW
Received: from mail-ed1-x52d.google.com (mail-ed1-x52d.google.com
 [IPv6:2a00:1450:4864:20::52d])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 2A41F40087
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:22:38 +0000 (UTC)
Received: by mail-ed1-x52d.google.com with SMTP id
 4fb4d7f45d1cf-6b8627e0eb2so5123961a12.2
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 12:22:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20260707; t=1798316557; x=1798921357; darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=CZCaiNdPFGHFamk1/RFMG5YWGGOShUbq09QQlaufKbQ=;
 b=GCl+c0mWMxuQ50AdH+qMopsNfMMKg+Q4ax2Vk3Z2sFW5su6I1lgD4jJpBm4vpGbNoi
 Pg8GgWNVMoTc8928WzFms6Cwh/qWFDzaWYqLcdEAuyQ2z3/E/bKsbdekrMw5eD+2ep6F
 2EC/fzXiy1uLeZHOrA7ASaE+D680z67aBOPtUe94nRNKlYELbyHRP7wuZKFDGJP7f87B
 la4j2zUha9hy1K0NBD4Edg0IUQbGBy3eEov+4gN/1rGF1vElM3mHG8V0k2t4nKlm2UxA
 5OD5nvOtmlLVMeYZuajF7adp68UGw2hD+Qg2VYKqvXvMfdLiEPptZ4ByJOgytQzGbgD8
 JUFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798316557; x=1798921357;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CZCaiNdPFGHFamk1/RFMG5YWGGOShUbq09QQlaufKbQ=;
 b=s11BOimDKwBbXiuyXpqdo0aB2UasnTnlRt72KuHDJZOSGGGCpxK5yUC2U+VPZWGsbR
 SBbvyQ/8IBP25qgZuGlDjvO5Vp19plMHfgBgf4rinrMmkk0QVutN5SBwWfKfqFfvO1P8
 fp3j342q6e2Pr8XrXEX3GEqkfOSBF8I3lqNLkN7uQDefMdaf3hPOLl+Cy46l21PnVg4Q
 wCxzmFlL4UXHNLEQo45bSKb4Q2suJfX0hEOG+R9VM1Za5dheLfv2/RJ3RaQQYS5Ytlyf
 7Eoxe3MKXqZiKUYyI1rVYyhk5bqIFwskaxnhd4EutTkFwbUBXjJ83am5s6EtgBwOrvdQ
 gDzA==
X-Gm-Message-State: AB4q+uFtDiYnQ4+suZJ44uPGsfscMbpjVxXTF+k4J7g3q9j5etfPb20W
 h+GPerFAX3peXAy4XZodCyALUhEzzqVsTzaiZuefuXrcJt2dR1OMabAwYYOySQ==
X-Gm-Gg: AZFdTZd37IAfnC4NaKltcTb+S/CicMuZQUqQnpbH4HVKrChIA5KZZz9t7F2LDjk+EB+
 opIu3da2IeFJp/EQSplT6d0JRBjKoM8ukxo0lPQZmX9cX/uDUCVg4lcPJWPeGIQvCiLPFWFiPH8
 OaezgaJcgsceDDnJM9XE5PO6noB26ysg5yCBrpX0HJAGro4/Ok0oRm+t8eWvvDJualEOOMTielD
 PwbXNUabVBT/FKbJUYCSjv9rU+gEo1EN3vunybe4sFXIkjL6T2i46/TseITYuaWITTkEa2M8yIc
 mdxhwnZICWdNhPXlWJk2aNVN79MUIN8pmqnlj0ikjRA3SgSyZnEnzN3KDrZUC3OTEKnUQ8t0wh+
 /nqXMY46baiMMSR7nwwGkmYj5POtU8kuUP5S6ce9G7qYDCFw3aUvZxHU6iz7P9T7ENjDvwygPcC
 BBKkPkZUKAqpQZKIn+pp94Ij/p40fZSHj0B1W5HYaVB9B0vnHiMXTknipVFlvty4SIeBvNFqxFv
 vag+iyJQmBQMayfEu8iQWGdxx6i5Q+ycTOV9yDZc1XrtIwa4bnLhkEgVel4Km6FmjsDMcNJMnVY
 C/sfTOIrynRzjTteeUaEzq86ihuR+qnNa2iE+GAlTuXsKdrgze4HnnbBcXtnU8Jt+q8YL/lv02M
 VOEHapIiKbyET8ihSiW4vIYKGb0IKig==
X-Received: by 2002:a05:6402:4493:b0:6d4:fc30:f859 with SMTP id
 4fb4d7f45d1cf-6d4fc30fc9amr5706029a12.0.1798316556556; 
 Sat, 26 Dec 2026 12:22:36 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6d4981dd0e5sm3256903a12.26.2026.12.26.12.22.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 12:22:35 -0800 (PST)
From: Yegor Yefremov <yegorslists@googlemail.com>
To: buildroot@buildroot.org
Date: Sat, 26 Dec 2026 21:22:35 +0100
Message-Id: <20261226202235.3634259-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2] package/libftdi1: fix python bindings on
 32-bit targets
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Daniel Sangue <daniel.sangue@sangue.ch>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since CMake 4.4.3, FindPython rejects the host interpreter when
cross-compiling for a target with a different pointer size, if the
Interpreter and Development components are searched together, as
libftdi does. Pass the host python3 as Python3_EXECUTABLE, which skips
that check.

A proper fix splitting the search has been sent upstream:
http://developer.intra2net.com/mailarchive/html/libftdi/2026/msg00022.html

With Buildroot's host-cmake, this affects 2026.11 and later. Older
branches since 2026.05 fail too when the host provides CMake >= 4.4.3.

Fixes:
https://autobuild.buildroot.org/results/ff0bce633aea155d87437a12f183aaf826b7f081

Fixes: 8f2228d6c9e2cc1e8447c3555d89495d0f9ba53e ("package/libftdi1: bump to version v1.6rc1-2-g92d657b")
Fixes: 612460dffda7566bce48ebcfb257357315ae73e7 ("package/cmake: bump version to 4.4.3")
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
Changes v1 -> v2:
 - the check that rejects the host interpreter was added in CMake
   4.4.3 (with CMP0190 unset), not 4.1: drop ">= 4.1" from the
   subject, name 4.4.3 in the .mk comment and qualify which branches
   are affected (suggested by Giulio Benetti)
 - add a Fixes: tag for the host-cmake 4.4.3 bump
 - shorten the commit message

 package/libftdi1/libftdi1.mk | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/package/libftdi1/libftdi1.mk b/package/libftdi1/libftdi1.mk
index 04ed3de562..f4e2d1aeb8 100644
--- a/package/libftdi1/libftdi1.mk
+++ b/package/libftdi1/libftdi1.mk
@@ -32,7 +32,11 @@ endif
 
 ifeq ($(BR2_PACKAGE_LIBFTDI1_PYTHON_BINDINGS),y)
 LIBFTDI1_DEPENDENCIES += python3 host-swig
-LIBFTDI1_CONF_OPTS += -DPYTHON_BINDINGS=ON
+# Pass the host interpreter explicitly, otherwise CMake >= 4.4.3 rejects
+# it when its pointer size differs from the target's.
+LIBFTDI1_CONF_OPTS += \
+	-DPYTHON_BINDINGS=ON \
+	-DPython3_EXECUTABLE=$(HOST_DIR)/bin/python3
 else
 LIBFTDI1_CONF_OPTS += -DPYTHON_BINDINGS=OFF
 endif
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
