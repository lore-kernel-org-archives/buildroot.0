Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72D3A606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 06:05:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=JsRjhxvK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wyRFZWb6
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 483EB80D13;
	Sat, 26 Dec 2026 06:05:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id veakZPHsg-YC; Sat, 26 Dec 2026 06:04:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 54E1580C98
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798265099;
	b=qE09+cOWhHIGYnAXnx2tPQtsTwnzR7AoDUVrgEdkmvfP6Jnts1B+3ZOesXnpFZIRWDv3
	 HfZCSon17fAyp7+Mgn7WLBk/CJka+7YrhsiYgM0adRQebzNLXXuaSkFacVs7XTGprnIoc
	 pabuUI09RWOgBNuLxdfrGMdhOYwsmP3dGPUHEAyb3aXuvjW5CtYBGM5ykHIFSSYJ9iI6D
	 OFBOhfA6pAB55oQzhv3aqRZp2QlIPmIKbf+ZGTYi4uSL4w2P2NJ3xzt/CZ4gd6wxA/7Iz
	 hqpiN45cscF1E3Wv9j2wGD/14eBlP0E0QKARKpxKHX+4QYWFHogdpAIqK3gq2G+ekdQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798265099;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:X-Google-Original-From:Date:To:Message-ID:
	 MIME-Version:Content-Disposition:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=UOZLGDtec+hSAsacnktXCMBi5b17Y+CvE+x1Wfjd3J4=;
	b=Azh493PH8HnvcoqX8wUWCyzYhC3DNFAEVz3nknHjldFvweXeqQau7BfnMMrlgmBlVBLx
	 2NXxqMx0wElWMYBUJ/Jr/uZBc8zC4mtcp1ShxF15/5dujqWhdXMq5KfiSZfpZqx54dl06
	 MpAxLdLpOFQQehyY8Yx1bYLCMY5zK/fB4ly/uyJELvdf80f2tZ/epce/x2qTummfiC26u
	 qhaHEv6p3v0dDTsA/I3k4Cy51lC5LFEEUOQbQG0+aQfMYpI3bhL5yq8b/otlPOoLdL/ri
	 jZ2KTxv+IXvhETUHBaUKzo/yrZ1Bt17rcAtswuLsLt3Hztn4NpDNFVePgxFImy5Zq9A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wyRFZWb6;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798265099;
	bh=UOZLGDtec+hSAsacnktXCMBi5b17Y+CvE+x1Wfjd3J4=;
	h=From:Date:To:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=JsRjhxvKcCyvQcpFQSIYz16gLCYWvbxY2gUFXaY1FUS1VSeHFGzutf3cM6KWe7FZq
	 ODbrS/0Z0Sp8qHEYW2tKCTerxNCbuCPtH5x6OcVITCnDO7RtU7y58xfm2rs083s8fa
	 KkMqgeu2XQ4DJ5ljBaoN9LfVJV4Py1apusFrF0e5lVQF4V9rKxn1+wqPrXlpc+Ft5N
	 Ky73Get7uQvnHIlVBqeUg0YvWx4opCYFMhT/Jb9Kkz8X9Z5X5z3NP2my2K3azsf4j5
	 CV1PGAVVVNMkgH1CKwY70pRLXo1kJfMgX1qRHzD5xq3cCuGmLAB/OhYY++2gE7mmwh
	 uOS0J8LXZN/KA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 54E1580C98;
	Sat, 26 Dec 2026 06:04:59 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id BF449389
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 06:04:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A509580C98
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 06:04:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Duajrn0vyH7H for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 06:04:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 18C0A808C0
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::52c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::52c; helo=mail-pg1-x52c.google.com;
 envelope-from=jeffy12354@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=wyRFZWb6
Received: from mail-pg1-x52c.google.com (mail-pg1-x52c.google.com
 [IPv6:2607:f8b0:4864:20::52c])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 18C0A808C0
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 06:04:56 +0000 (UTC)
Received: by mail-pg1-x52c.google.com with SMTP id
 41be03b00d2f7-ce1d4b727daso2121153a12.1
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 22:04:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798265096; x=1798869896; darn=buildroot.org;
 h=content-disposition:content-type:mime-version:message-id:subject:to
 :date:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=oJ8BROSUWgjA4VLn3T9TNtbrllJKFeUi/QX1bjDfmuc=;
 b=wyRFZWb6A/UJYDwRw7s65LkujKMtAsnmkQh51vJHYP9l6bHZotzI6CtDI/q6zz6eSG
 fuOBByfzR8YBfeWz23bkvBjOikvRp05Mc551Xa6zdT/cuxncnNiTkxnB0gEnWXNIj2tH
 ExRLBXs9tqLhGSSwDbYDx6+RaT9RMh6AUk4696HxR9KdvGCeeFeYQsWPYIzrjhRBSVwh
 RRQ+w3g9a+S5h1dK7vOXx50wKeqAD/ADN/nfO7LVj1Z2EbwyviPBLQwy56ydgW+REm4w
 Yqv26ze541TuSOd6mbt91SeO4QuHOpNkGBGuGRdrFLrcl2itZmczIqA/biOVLGikfa3J
 s20w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798265096; x=1798869896;
 h=content-disposition:content-type:mime-version:message-id:subject:to
 :date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=oJ8BROSUWgjA4VLn3T9TNtbrllJKFeUi/QX1bjDfmuc=;
 b=s0adLIC2EqKg131o7NQyMfl424zotVMZAWL9SI1fACfjNCTi+rhdzIA7Hl+EAb7Esz
 pny+yx1AS8qKvo+EZLYXpfvMmG3CN0UKrpi5BfXhI+zPXXyCikAMyHvtEbrzKCFsA3IE
 FhZ7oQjkZAIlQGH/+vqT+7oYi7qp0/XCx11GErx4SWWOWaSIcyd3TC9rIH1SNuZHiYYx
 jNeBbyQi+T1kvLHQ2TwaY2Z0F9cR77nZWsX5iVh3+99kfT4yU6PwJkMUsV0cxdNzuzIj
 jQkc4y7ngJHi9oLegNpzsCRJffribXbR/Mu+XZtRVDQc9gsORU1isgDbzCckebdq5gJm
 n4QQ==
X-Gm-Message-State: AB4q+uHmRABRSuGHdjaQqy/0K0hp/tDhj9D9GVMOHNUSGy76TSqd1MmR
 bQ/1579LHlQS3gy8M71lrr33y3kSNa6nu1laKwcWZqYC5NAQ28T2sk82AHkx4w==
X-Gm-Gg: AZFdTZcSq+euQ5G21mA4qUr7QD/TQ2QccGRLms6Mhzg0K3BmhPL4cCZ+tes1HY+/Ys1
 2jxqNeIs+LRkNroDEQk99j+0SsTNdsSwGM+0Ibx7by86hXtfhTJpVYurvHg4wT3lr/V0TfDEa+6
 m8dTHBTdpxXF9uE5gjaluuxzPX/aoDrH3uDnY9aFgu3Mt0snbRx5RLfdo+y1mqQHK4dVaGmv5jo
 PIpOR46q7dSUG8wriqjNmbEpaf8h/nRTOSy7XBK/BvomuT8Ri2vYqlUDl6QaZv2uLc8iu5PLUVD
 mnj9ottJYElsSZaa5w1kiljrX21Pu40T7KH0UJVL1zNjIpjiKHrXF/1guUEk96uVr2ixUouKQhf
 ByhqBEYx0p4dF7CUO3T4r9mewKcH5Aew6j8Tq2TkRsyy7Cq4uHnMnWHYAeuNNmJ2c4KQBvCqO4q
 DV57rfRi17XQO19fWvRK66r/BGq+mUyjRkf6f6jWZZ7LebnPNYZ4G9DgY7qPkhag9oIPgur1Ym9
 LVtnM29ZNn9pU2yrHSG1mwNgyKGGef9szuGQiLOowqUr+boju7OPyafvdbWQS0Vj4MrmoFRObWQ
 NImSJ1KJHzi4ScEhdmX9axBKxYPsj2Ya7JkilG1ponRb1mcEkaDJp1307g==
X-Received: by 2002:a05:6a21:a09:b0:42f:3d0e:9d89 with SMTP id
 adf61e73a8af0-4306c86eb42mr9942729637.30.1798265095980; 
 Fri, 25 Dec 2026 22:04:55 -0800 (PST)
Received: from example.org ([103.197.30.140]) by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce41d1535besm16016466a12.17.2026.12.25.22.04.54
 for <buildroot@buildroot.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 22:04:55 -0800 (PST)
From: Jeffy Chen <jeffy12354@gmail.com>
X-Google-Original-From: Jeffy Chen <jeffy.chen@rock-chips.com>
Date: Sat, 26 Dec 2026 14:04:52 +0800
To: buildroot@buildroot.org
Message-ID: <ay9ZBLEut8s0wNnE@example.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
Subject: [Buildroot] [PATCH] package/busybox: disable GNU regex options on
 musl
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Custom BusyBox configurations that enable EXTRA_COMPAT or
FEATURE_VI_REGEX_SEARCH fail to build with musl toolchains. Both
options rely on GNU regex extensions that musl does not implement;
for example:

  editors/vi.c:2397: error: 're_syntax_options' undeclared
  findutils/grep.c:180: error: unknown type name 'RE_TRANSLATE_TYPE'

Disable them only when BR2_TOOLCHAIN_USES_MUSL is set, so that builds
with other C libraries are unaffected.

Signed-off-by: Jeffy Chen <jeffy.chen@rock-chips.com>
---
Tested with utils/test-pkg on master
(a287a476ab2d4096f7df2f961f4725454d2a3ad1) using a config fragment
that enables both options: bootlin x86_64, ARMv7 and RISC-V64 musl
fail without the patch and build with it; ARMv7 glibc keeps both
options enabled and builds either way. utils/check-package reports
no warnings.

 package/busybox/busybox.mk | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/package/busybox/busybox.mk b/package/busybox/busybox.mk
index 7bb40ee2..f2146588 100644
--- a/package/busybox/busybox.mk
+++ b/package/busybox/busybox.mk
@@ -328,6 +328,15 @@ define BUSYBOX_MUSL_DISABLE_SHA_HWACCEL
 endef
 endif
 
+# EXTRA_COMPAT and FEATURE_VI_REGEX_SEARCH use GNU regex interfaces
+# musl does not implement.
+ifeq ($(BR2_TOOLCHAIN_USES_MUSL),y)
+define BUSYBOX_MUSL_DISABLE_GNU_REGEX
+	$(call KCONFIG_DISABLE_OPT,CONFIG_EXTRA_COMPAT)
+	$(call KCONFIG_DISABLE_OPT,CONFIG_FEATURE_VI_REGEX_SEARCH)
+endef
+endif
+
 # Only install our logging scripts if no other package does it.
 ifeq ($(BR2_PACKAGE_SYSKLOGD)$(BR2_PACKAGE_RSYSLOG)$(BR2_PACKAGE_SYSLOG_NG),)
 define BUSYBOX_INSTALL_LOGGING_SCRIPT
@@ -447,6 +456,7 @@ endif
 
 define BUSYBOX_KCONFIG_FIXUP_CMDS
 	$(BUSYBOX_MUSL_DISABLE_SHA_HWACCEL)
+	$(BUSYBOX_MUSL_DISABLE_GNU_REGEX)
 	$(BUSYBOX_SET_MMU)
 	$(BUSYBOX_PREFER_STATIC)
 	$(BUSYBOX_SET_MDEV)
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
