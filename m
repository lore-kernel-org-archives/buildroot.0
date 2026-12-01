Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AA0E606A332
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 00:20:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=kkbiltKT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YWjAvFOq
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 364DF607F8;
	Tue,  1 Dec 2026 00:20:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uaytrB5jxi3R; Tue,  1 Dec 2026 00:20:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 52215607C6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796084443;
	b=qGLMwEFffGzG5O/amspDTXjvVdZeV7mj/s3EimhYkDiTTXsQXWIvQebwHRaD9UyvlzmK
	 Oc14ikK2X9t4XWKcb10mhIVHfkKZT4mg5omolAsgw9vXnihax4iNY1ZgbYnfG4lhKxUlK
	 iEH9mE0GKbUrXjntc+Ek8qm/zwhUk8+3Yo4pmcoNrkURsaPgb8rTtsIfirSrQ2kkVIb9P
	 l+8TeI4vKwnsB185mHdPkuxYlYVW6YGqX10948uCYb72/CCv5JI0CtuvPaNyseswKyidf
	 jnauO65YJ3JdL9WRh0U/mHnYV2U40tVBZ2DJamo71C4WWxDONdMptL8N3UhMO9rG3cg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796084443;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=h7b9NNP2jIq0bTSqvb3Xqwrgec528NxgeNFtaKZMOeg=;
	b=N2sgDKjdZPFMK/RTBVAuF324f+f4Laqo2zB+ZK5WOqStfXP91WhVmbQB+DgyfHj8fzdw
	 DwsMGq+6PagjvwWW62qFdZQ1H4ni1FCDjSenthM8q1Av9mSt9y453HnEpV1ibsLpdgLOu
	 IZrdy/nx+6jSKj3KK3CInQkXGaOSGk+MIAqA3/5kYqCmatMwzV6twCjY5XCTdlU7h+Zcs
	 wjfzdZUBfLEZOZh28ioSOOpSIqUnhWAfLWtqcRIOj4n5wmFtzQ9qO4fdK0pLJ/i4+0YvH
	 bHHX2jwiM0vEIpFgeOS/UXdYPxspoBhrRKq+pnp1fWelCecXO+bn2T8UcJORywRvRVQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796084443;
	bh=h7b9NNP2jIq0bTSqvb3Xqwrgec528NxgeNFtaKZMOeg=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=kkbiltKTIhb5x0UZi1Ptbr7kjGQygef9yKxhd+JPTvEIHBk7xifgnkZnCeAd04kUb
	 7PwKUzkHfe5Vm2POgntT9Tz/sLKMIX6NQBlU9Pvf9PReCJF4CQRsOJihTTsEMY1D9J
	 1kE1CbETBkjZ/XcaKWULIe8S7p1+/Xvsc4f8UeeSBSY0v2dtdsxHg4/9le1HfLd26i
	 T4rd+pnZ4ZqVDAXLx0pLz6/V4y2X50X8gJL1rVxfkXZUDym+x8dQav/2Vv3aJUPKEn
	 ZKYdxMuO+fSn7ekLnsp3rCZVFPY2pj58Zzb/cGkgix1yl6qcEvLnCTUv7NT87qn9W0
	 kzZW18KZ+CLsw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 52215607C6;
	Tue,  1 Dec 2026 00:20:43 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 1DC54325
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 00:20:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1BB294009D
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 00:20:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aH3GoV4XzhUJ for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 00:20:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 373F840079
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c30"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c30; helo=mail-oo1-xc30.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=YWjAvFOq
Received: from mail-oo1-xc30.google.com (mail-oo1-xc30.google.com
 [IPv6:2607:f8b0:4864:20::c30])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 373F840079
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 00:20:40 +0000 (UTC)
Received: by mail-oo1-xc30.google.com with SMTP id
 006d021491bc7-70b875f6f1fso8888212eaf.2
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 16:20:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796084440; x=1796689240; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=0tP3kPUaqxwqyG7wMQybORw8N7fcNeAn85zG1ZU4wfQ=;
 b=YWjAvFOqEa3qb3VFvgAOSvRYN9d9rArx6q6c+gh1bmV8THkjAt8Ej3dKFMccnHXcdM
 L3L0CqYFiVGEFWWkKhcjbxckIUYqaWA9OX6xFyqTdQznko6jO0I7KCZzFL0SqtGzGM6I
 ooYS5G8Q1gagg0+SSZya3xHwrt/1h2plgygEuT4tfvTIRPvVhqfalqYxC02vG3KgjFQa
 YgewmBCo+kzlAB/OLvBsZRhq1OiAfqLrTCW78PUUa+linCHK90d5eH1A1xLsJezxv1Uq
 y9F6LYE4Db1hzidfPTkSNhwQ3dN7E0H3ZbnmVkTpAveupBRIn5MVlDJC8Pvvuc2Uw8P3
 vB0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796084440; x=1796689240;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0tP3kPUaqxwqyG7wMQybORw8N7fcNeAn85zG1ZU4wfQ=;
 b=mX/4IydFNxmfev3XNDDQayWzbIMXaXDE/e3NkTdzI+IYiRyxAWwbEUo90WAmBjgfy2
 sMHue5rn2HgRyt5G+3t9M9p8isyIoKETYgYz6v/VZgzsoxbd2pqXzcY7lFIh4H36Up8O
 Fd1K5cefV82WtTqK4x79FnImw+JFaNWcRMOLab1qiP8pQkGEUXVFXxqKQTMHdJ8Dh9bH
 YwlTXDKW/jL7ZjJ8GS1ZirYCugCr5ulpMz0p5Z5HQqfmsznJXZzMv4sUIlpPaTvB4df7
 Qm1ITpHmtB+ZtFKnCOsbyXtQPtNf5Rr+rGneux4Ce2SMywTCP2tWZKEAGgpFdHMwGEAo
 6mlA==
X-Gm-Message-State: APuU4Z8bK0clWzLAsLrlNmY2oiEU3Ji2+JQ1AEpMME9G81ZV6OZu0nE1
 IkFbbw+QSjNJlzWs/o5EzJ6v6qUCWComcTPGEg8OgugT3+GXQR1+WquaT5i8a5e+
X-Gm-Gg: AZFdTZdnG8gIuXp6K+9OgWBmFJjwcMnhWb/ieScHQnee+Dhx8ozgk1Ksb/uJSajJz6C
 FJbxn+be19pXIIIosZnA7xRSKD3cO0hHWV+ddGl4F2XcaxD0uJRkPPj+8mK9i6jt0GsmtiYi0Bj
 CiAzeaQz/M4KEa5PZm5Ql/jv/YeJtnFHSkx4rsBHry5dQSnhkE2qA43G+dFgMCH18JM64qYNpCZ
 KTRJvsU1ztGVrhGqPhPLlUgviXhi/fA9Y3+tiJsYsehmJHSg4n3eTFzzX6wYH8+ug1xRid5Ellb
 zqVKd6EOeSZ5NcYfc4s1WNS+08JIEv0drArwmuGCZkYZrTljbGlYNqq98MPTHyHctH9Ks/F82DU
 X5xDi6aTo68fBOO9DKOvMwQOmec8VgzEmwETvGX3lJ3a7j+xvUY48Q6Xy591gADM6u5womn7gxF
 Taa1Oz6oxpZ9YUIKkgO6KvwUhJC0GJD2G8DEmXgbQybuVJimPBymngusPkYH4YHmNXV0wyARaAp
 KpATURd71grXl8Tf0GpCl7DCaNuL292TnvqSh8ZF8q4kYysIDVW64ynv9wtqOBp13wu5YHK5Eee
 4ewo97b47KCACdmUsqK2krecsn/tY2/dTudTZwoL8OgGRlm2t/EEgTtc0sxKpgiXtOhlb8OLTZ2
 cmTI7o0tJYWUpiOR0pgWz8mCU8PuasKFVboCOZ1ryVhEtVuokGPRGY+0g0QrUjejID4SYKFNYKB
 VjKl1wKpuJLh+ndNQdba8oOaZGXijEqrxEK5szxd6u24JeM7+3F9XZ9x9jtoBCE7HtCmZhPkrZK
 9Cc
X-Received: by 2002:a05:6820:16a5:b0:71b:7b70:6725 with SMTP id
 006d021491bc7-71b7b706854mr16017409eaf.27.1796084439947; 
 Mon, 30 Nov 2026 16:20:39 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71b38015c51sm23726743eaf.3.2026.11.30.16.20.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 16:20:39 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 17:20:04 -0700
Message-ID: <20261201002025.1461003-8-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-regex: security bump to version
 2026.11.30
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fix a use-after-free of capture objects and an out-of-bounds read
during partial matches.

https://github.com/mrabarnett/mrab-regex/blob/2026.11.30/changelog.txt

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-regex/python-regex.hash | 4 ++--
 package/python-regex/python-regex.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-regex/python-regex.hash b/package/python-regex/python-regex.hash
index 15b6be7949..0a3fe41bed 100644
--- a/package/python-regex/python-regex.hash
+++ b/package/python-regex/python-regex.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/regex/json
-md5  808b0decf8105ed89a5863dd3fbcb966  regex-2026.11.7.tar.gz
-sha256  8eedab0d8ac69b0602628bc59ab559d09007ff3bcd92aa740e62b10315403007  regex-2026.11.7.tar.gz
+md5  0b1ffd7b847068bbd61b0b67ae34c360  regex-2026.11.30.tar.gz
+sha256  6f40525f29f780b384f85511d83c4be4ae3832ed1a5eb786cc13cf3d62a7fef4  regex-2026.11.30.tar.gz
 # Locally computed sha256 checksums
 sha256  bff55ef4cdcc8c14ce259f8e8ab60e264418440d6335f4dc138273fbd506144d  LICENSE.txt
diff --git a/package/python-regex/python-regex.mk b/package/python-regex/python-regex.mk
index d82fb551c8..a480040074 100644
--- a/package/python-regex/python-regex.mk
+++ b/package/python-regex/python-regex.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_REGEX_VERSION = 2026.11.7
+PYTHON_REGEX_VERSION = 2026.11.30
 PYTHON_REGEX_SOURCE = regex-$(PYTHON_REGEX_VERSION).tar.gz
-PYTHON_REGEX_SITE = https://files.pythonhosted.org/packages/f1/54/e3bf7a314a5e5d0bab5455cfcfc7634ca136fc8b249a7c15c829e88b00f2
+PYTHON_REGEX_SITE = https://files.pythonhosted.org/packages/a2/60/19b5ec2ec57aeebbbe885ef4ee4722e135397b682380ecaf5e17fcbad068
 PYTHON_REGEX_SETUP_TYPE = setuptools
 PYTHON_REGEX_LICENSE = Apache-2.0
 PYTHON_REGEX_LICENSE_FILES = LICENSE.txt
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
