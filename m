Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B89BB606A31D
	for <buildroot@archiver.kernel.org>; Mon,  7 Dec 2026 08:03:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=JOj53R2/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nTjahUgf
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8A90780F5E;
	Mon,  7 Dec 2026 08:03:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CjEKVXdmg5pL; Mon,  7 Dec 2026 08:03:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9247D80C76
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796630622;
	b=YX2ORx7Ecs1OQLyIvcBt641rB9MmtKkbJSucXVkUAH3iHcgYlxLxK3SiwXTLuKwvzXjd
	 v8MKNgCQv9PSCvE+6Up86Uh+RN9KIwOBXAWgFNkGxoLkoctAXpzdAxIYeAQNw8Gv0fO9T
	 BRInZ7mIQ/UNYI+k8vbV6flW2nZtEFXVxt1mGzjCE5j3VamND1Ccg9VS6A+t9TNYeksyV
	 5qNL26bK6ZNu0LsYZi3+kloxkf5wvEhgbmDc7NpHMtqdTYAQ/esk/2u3i47xBjFEx+7PS
	 yrY82nVzZjsy1UUrhVRTMSRCXcVS0QMoZLdnYjEVKmRVd7i7NtZbm4TnnZ9mINC0Mvw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796630622;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=imnht1/vHNonLu5nB88kfMRAZQ4r/4+uw/BUx3FC4pI=;
	b=c5pSyCyFJXknVTnBki2V8EnqBqV5DzpvXQCkOTSG92amT+ARCF0Uov144q41aP3198PM
	 lWGTh/sMXpUOgMxSDfuW0U2eFHU0LxwxqRImbvmbVnSxwR7uazrj0PO/JN0wqDvuBY5Wz
	 kN2+UH9dDyBr+UE7FLGtGY8OJ1J4uowDusP1O0Az1q2BFsMPqmlrkq7dSNZLsfrGgB/+5
	 dlBEIAbNh+/HaQaEcUZBUIiopLzwa0kvI0oDpqy8KX/CkzrfwSYJdsUrpBi2mIbjv2srV
	 kCW0Yg0SfdNhsQzFbRN9bgEwA3/GpHQzR81bWpdat403lt2E4QLOsR0GznHkWtWKKqQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nTjahUgf;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796630622;
	bh=imnht1/vHNonLu5nB88kfMRAZQ4r/4+uw/BUx3FC4pI=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=JOj53R2/vVxAo+7h+PMu+Z+pAZehMUJ/pmDhp7+kIH80iK71fQepUEIJDr6v76Kxt
	 PQnv3sNgCb1FkIjcHyOQy67l9YRaPFhJqyQCZKEWRczAbm62v5U+Qy56ZILrujPqcQ
	 Kg3qfthg459rnTEdULqDRzcXTlmOHCuUri2BRwEGVbsbaOypi9DKZcknqc43u+1n9R
	 I/yyUwYxFhdRvOa1HgN+KHmANEki3xBwD55TMMz/IvQ4nQdTB+u2li3wxO4AAiGPBC
	 oDQjH2d4LD7hSLd5LSaSqRw4/CU057K/PF5eRxb1zlf8EcGYsucCzLtExLiMmYLkTN
	 PhhYsE93p+BUQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9247D80C76;
	Mon,  7 Dec 2026 08:03:42 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3397525C
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 08:03:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2521F80C76
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 08:03:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id y52iHWS5XwK7 for <buildroot@buildroot.org>;
 Mon,  7 Dec 2026 08:03:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 02F7B80C0D
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::333"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::333; helo=mail-wm1-x333.google.com;
 envelope-from=francois.perrad.86@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=nTjahUgf
Received: from mail-wm1-x333.google.com (mail-wm1-x333.google.com
 [IPv6:2a00:1450:4864:20::333])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 02F7B80C0D
 for <buildroot@busybox.net>; Mon,  7 Dec 2026 08:03:39 +0000 (UTC)
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4bbcb9bccf6so29437585e9.1
 for <buildroot@busybox.net>; Mon, 07 Dec 2026 00:03:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796630618; x=1797235418; darn=busybox.net;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=tUnApxPHqJTpH2oxgzhe96/fXM7AFjFmvxLm2rPaDfc=;
 b=nTjahUgfhg5aT8oUtbF1bGnKVUn6N4KCy4afrOnKuMFTsBvGCtrvyOtHqUpACnURNv
 1yT8bN1hiIZC8JGFBWemeOkuDlDEOwRxUL5k+atiB8pJJnfZsBx4CmpznOpQetjsNmEK
 YKVB2fHMFoq042xHmr/Z/zu0qg9RLK6wOoYXpTXbS3kiL5CAgaxqvOw1LTu59zGtDYja
 s4sJRvGy3OAJB93AoiM5tjAbzB0hSlm+sCP5gI8SmBDD3Ehu8OsqRMVmI45Kfdkkn6ID
 t1XN+HaNJIZKOwJGfDKUyMizE5lVj55wmSqdyl0mleIBsd3ossLUITOp4xL7C8z0N9X4
 myQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796630618; x=1797235418;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tUnApxPHqJTpH2oxgzhe96/fXM7AFjFmvxLm2rPaDfc=;
 b=RyeQcAJ+TuUkf8AD0TaScfdfTukvxhcdVU7Nbj6SIcvaPrR+jBFp1RGsBVRxEwsKJD
 eRpr/sss3cV41u3XkerVfvg2OlfXGHm8Y7LhT/AfYfGETw77ZchBKBGFiL1YTB9u2wqO
 HRKobTWD1t9Z5oXyanHWP6JCNC75MZ+2GdZDk6Tar5GCzoMC0Yh2VyzODBoTiqFFjRZC
 d6f93l8NKDwwDT+EKJjd1uCaklkLEbrHXwwPXFQUDBeW6k+CV/5CFQPXDWkz7OVYYrm0
 jb5giWFthRqBMHl3kxJS9gUKMe83MKvTpDhJ0+Uq2+pJU+Xp7QJ6yzs4OzqZUi1O/T/9
 D1HQ==
X-Gm-Message-State: APuU4Z/dTWy26m2ZxIVdOvj8/5ScXglDqC6I1O0WsL7h74Rm8RzBPdvF
 sKe5+4bl4u7HhMJjDx3ZbDgyxN6kw8sMPgxQKjA9dt7XeVEx+d3s1Nz+dFLUMg==
X-Gm-Gg: AZFdTZd8icKxgmMxV608m8qsQc/7fFA52yvuiuOS9bhpNRBmeknm4Q4NhnwS9VASFZM
 pvnNQSzaMlQlhmvqQ+a49y+plGkCipKTnT8SAKG6JHynd/7eFYUC/k2rq/L8xkudakfoLtkRjHI
 sHetY8TXsHklXxVlrgZxalwR28/97wkmVLwC6bngTyF0IHVgigG5EN99LdXOUwE+2syXBV3vf+8
 fCzQzEEy9vIWpu7sfuUmHfgoAInxLJCXd8lkEBG0s20i/cyL/4QbH0CC4K6Rt9mEbyIL6wgsbho
 uedcpy+YW4Vy3P+XUXWZFtEqQQHssJu2F1nRNazQvFBTYLYWJs3uwmci1RsIkQV90q/G1NQwZM4
 b6D4d2MSBvQbxUnreokd25EA5tba6brLhqqUaQ5wz0LPf7W8mZJq7AX6ZbEpxP1oIbBUScGC0EO
 K5lA1VnAgAvCoBQCxTs0lPx6EYr+jZdCdYbvyjOyYmFCaaDLsyjnzRyXlrxw5SeCd0gjpodKuqZ
 +6dacMB3TgV2KtYX70Qedj9OamoiANq4clMCpPWJIo6M5KWmUKS9abigRmcIJWPZRtrQonhnDb+
 hzX9Q7ts746dJG+vKU0FWHt+/KbHQHiYiksHiHqKJ4UDqcGx3B/XJTlF7ZlxisEX2EHm0gYCw1c
 kxM8G+1QG
X-Received: by 2002:a05:600c:4688:b0:4bb:b796:66f5 with SMTP id
 5b1f17b1804b1-4bbecdd5278mr204660715e9.6.1796630617710; 
 Mon, 07 Dec 2026 00:03:37 -0800 (PST)
Received: from vm-2404.. (143.184.66.37.rev.sfr.net. [37.66.184.143])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe00daf7fsm400832375e9.13.2026.12.07.00.03.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 00:03:37 -0800 (PST)
From: Francois Perrad <francois.perrad.86@gmail.com>
To: buildroot@busybox.net
Cc: Francois Perrad <francois.perrad.86@gmail.com>
Date: Mon,  7 Dec 2026 09:03:33 +0100
Message-ID: <20261207080333.272963-1-francois.perrad.86@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/perl: bump to version 5.44.0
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: Francois Perrad <francois.perrad.86@gmail.com>
---
 package/perl/perl.hash | 12 ++++++------
 package/perl/perl.mk   |  7 +++----
 utils/scancpan         |  6 +++---
 3 files changed, 12 insertions(+), 13 deletions(-)

diff --git a/package/perl/perl.hash b/package/perl/perl.hash
index 7649ec47c..f6041ad6c 100644
--- a/package/perl/perl.hash
+++ b/package/perl/perl.hash
@@ -1,10 +1,10 @@
-# Hashes from: https://www.cpan.org/src/5.0/perl-5.42.3.tar.xz.{md5,sha1,sha256}.txt
-md5  fb96e6cf064bf374e84ef232b0eda5c1  perl-5.42.3.tar.xz
-sha1  1d878802a55eacc778bb1d84b1f1b8ab9b22cc96  perl-5.42.3.tar.xz
-sha256  c9387e1473a1866935cb047ece7c2e0a80767a3acdecb79d4a375f8a95970ddc  perl-5.42.3.tar.xz
+# Hashes from: https://www.cpan.org/src/5.0/perl-5.44.0.tar.xz.{md5,sha1,sha256}.txt
+md5  55761cf1543af326492fd194647796d1  perl-5.44.0.tar.xz
+sha1  f64277b1a19107491ebd59249a33b7ea986eadd4  perl-5.44.0.tar.xz
+sha256  505cf43912e9480495c344c70260452e32aa2a73c546a026b3f100053b23ce91  perl-5.44.0.tar.xz
 
-# Hash from: https://github.com/arsv/perl-cross/releases/download/1.6.4/perl-cross-1.6.4.hash
-sha256  b6202173b0a8a43fb312867d85a8cd33527f3f234b1b6e591cdaa9895c9920c7  perl-cross-1.6.4.tar.gz
+# Hash from: https://github.com/arsv/perl-cross/releases/download/1.6.5/perl-cross-1.6.5.hash
+sha256  81130cd4b8c6d9eb2a1959f37d44391a46ad6a6794fc41fed5441f74e85e3dd0  perl-cross-1.6.5.tar.gz
 
 # Locally calculated
 sha256  dd90d4f42e4dcadf5a7c09eea0189d93c7b37ae560c91f0f6d5233ed3b9292a2  Artistic
diff --git a/package/perl/perl.mk b/package/perl/perl.mk
index 43820cfcc..74379f955 100644
--- a/package/perl/perl.mk
+++ b/package/perl/perl.mk
@@ -5,8 +5,8 @@
 ################################################################################
 
 # When updating the version here, also update utils/scancpan
-PERL_VERSION_MAJOR = 42
-PERL_VERSION = 5.$(PERL_VERSION_MAJOR).3
+PERL_VERSION_MAJOR = 44
+PERL_VERSION = 5.$(PERL_VERSION_MAJOR).0
 PERL_SITE = https://www.cpan.org/src/5.0
 PERL_SOURCE = perl-$(PERL_VERSION).tar.xz
 PERL_LICENSE = Artistic or GPL-1.0+
@@ -15,7 +15,7 @@ PERL_CPE_ID_VENDOR = perl
 PERL_DEPENDENCIES = $(TARGET_NLS_DEPENDENCIES)
 PERL_INSTALL_STAGING = YES
 
-PERL_CROSS_VERSION = 1.6.4
+PERL_CROSS_VERSION = 1.6.5
 # DO NOT refactor with the github helper (the result is not the same)
 PERL_CROSS_SITE = https://github.com/arsv/perl-cross/releases/download/$(PERL_CROSS_VERSION)
 PERL_CROSS_SOURCE = perl-cross-$(PERL_CROSS_VERSION).tar.gz
@@ -28,7 +28,6 @@ PERL_EXTRA_DOWNLOADS = $(PERL_CROSS_SITE)/$(PERL_CROSS_SOURCE)
 define PERL_CROSS_EXTRACT
 	$(call suitable-extractor,$(PERL_CROSS_SOURCE)) $(PERL_DL_DIR)/$(PERL_CROSS_SOURCE) | \
 	$(TAR) --strip-components=1 -C $(@D) $(TAR_OPTIONS) -
-	mv $(@D)/cnf/diffs/perl5-5.42.0 $(@D)/cnf/diffs/perl5-5.42.3
 endef
 PERL_POST_EXTRACT_HOOKS += PERL_CROSS_EXTRACT
 
diff --git a/utils/scancpan b/utils/scancpan
index 276c79b4e..8b266e150 100755
--- a/utils/scancpan
+++ b/utils/scancpan
@@ -488,9 +488,9 @@ use Digest::SHA qw(sha256_hex);
 use Text::Wrap;
 $Text::Wrap::columns = 62;
 
-# Below, 5.042 should be aligned with the version of perl actually
+# Below, 5.044 should be aligned with the version of perl actually
 # bundled in Buildroot:
-die <<"MSG" if $] < 5.042;
+die <<"MSG" if $] < 5.044;
 This script needs a host perl with the same major version as Buildroot target perl.
 
 Your current host perl is:
@@ -498,7 +498,7 @@ Your current host perl is:
     version $]
 
 You may install a local one by running:
-    perlbrew install perl-5.42.0
+    perlbrew install perl-5.44.0
 MSG
 
 my ($help, $man, $quiet, $force, $recommend, $test, $host);
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
