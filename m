Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C886E606A693
	for <buildroot@archiver.kernel.org>; Fri,  4 Dec 2026 06:53:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Krgze4K+
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A12AA40D7D;
	Fri,  4 Dec 2026 06:53:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dccJHfONl8QP; Fri,  4 Dec 2026 06:53:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9080340C93
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796367211;
	b=oIqkIdvEy2mbOQTusYrsib11Z3Tc0JdJFCE3aP2ZZHRrI91R4pJuwuWy2gY9DEW9WwZP
	 hYv73LnJpOflmZqIJKGx3sBEvHOBxUPaZPeQiaF3PxY4kAelCOi+coPQAYnr+oMI43Z9Q
	 YwwiYq3CUMFp0KNeliOJJxVpFgMjG9bSLEon2HGM6K9v3xCFlyfwpfG2K7ICl2R1voR3b
	 1Eoo0C8Ipml+PSbIlKBtMplXc+v311X5QWdX32lGM5D/kUaM6PS54TRTJ1oTsCfCJHv1k
	 GGCOsqijWLKoOMHAUMRwBAGyWOkjRrfGoFbwx3dgxku7EjkZSUkdQO3h8YrZ5FMMxDA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796367211;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:Date:
	 To:Message-ID:MIME-Version:Content-Disposition:X-Operating-System:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=oH2ig/W9tRhStXBdWjD1q0GBVSo1ay3+pouQAeMrOYs=;
	b=Fl68N4DQXKaHZczgN+m/weCI3c2MidgZlv1o7HWbqWtyXRgTy+7i620O5uKsii7bpkok
	 mUfMzIZN9/IscifxTyO1lEQ8u3ECsZvIxdpGAfBzD1ScHWZ0kGJnQIDVKb55gQQ4kHOYe
	 2o43FVw9LtmfI+jsMrsc8b3yegRwK6uhUkTQPcv5jTpH7PVAXUWhiEPY5+BYpS3EQEmik
	 Yp68L2xFdh+tQiETumBo/VW6XGylQLpMzQd55vaKxfHZUezPGIFu0Xm3AyuYJRmgPEPmX
	 80RFIYg+Pyx+hQieEohchY/ItZKMoWc/CTizpJ1vrsSDvdBqUYWvbM4B2YvKm0zZ50w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796367211;
	bh=oH2ig/W9tRhStXBdWjD1q0GBVSo1ay3+pouQAeMrOYs=;
	h=Date:To:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:From;
	b=Krgze4K+kHrTQZfSYx0u2kZfQs9VQ4KtoA2Dtp81QGc0fY4MB8byS0RBFqrSX8Vwv
	 P1Kt62Y9TcbAdnHR31uQdKPyzAsf2hrGa0kqCjid8u2rnl4UjB1yILWUE6f8O/e26X
	 8Z4rCx20jXChxSjrwOH1KEjqOkERb8tZ+xx10WVFeqo49lcpMp4PPNdvGAG//l+fwo
	 0iNRxEwSeyGWREUtjoxnrqrNjIu7Dmg+xPAqVjvW28tpzDa3M0VSgMXvHolCAHM8Eu
	 AsQZq/GBaxHujeKgXOclBSYXEHDpKLf6iDB89rZskv2cWVstnPtIcmSlmSxvsE4HwC
	 hxrBjquAP9t/A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9080340C93;
	Fri,  4 Dec 2026 06:53:31 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4C397325
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 06:53:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 49D4984160
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 06:53:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XdtV1Y9pR2s3 for <buildroot@buildroot.org>;
 Fri,  4 Dec 2026 06:53:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 69CF583C5C
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=89.238.66.15;
 helo=helium.openadk.org; envelope-from=wbx@openadk.org; receiver=<UNKNOWN> 
Received: from helium.openadk.org (helium.openadk.org [89.238.66.15])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 69CF583C5C
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 06:53:28 +0000 (UTC)
Received: by helium.openadk.org (Postfix, from userid 1000)
 id 106E831E4F59; Fri, 04 Dec 2026 07:53:25 +0100 (CET)
Date: Fri, 4 Dec 2026 07:53:25 +0100
To: buildroot@buildroot.org
Message-ID: <axJjZRCuxq0wlDmy@waldemar-brodkorb.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
X-Operating-System: Linux 6.12.113+deb13-amd64 x86_64
Subject: [Buildroot] [PATCH] perl-cgi-session: security bump to 4.49
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Waldemar Brodkorb via buildroot <buildroot@buildroot.org>
Reply-To: Waldemar Brodkorb <wbx@openadk.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CGI::Session::ID::md5 versions before 4.49 for Perl generate predictable
session ids from low-entropy sources

Fixes:
https://www.cve.org/CVERecord?id=CVE-2026-56016

Signed-off-by: Waldemar Brodkorb <wbx@openadk.org>
---

This Update needs perl-crypt-sysrandom as runtime dependency now.
Package sent to the list.

---
 package/perl-cgi-session/Config.in             | 1 +
 package/perl-cgi-session/perl-cgi-session.hash | 4 ++--
 package/perl-cgi-session/perl-cgi-session.mk   | 2 +-
 3 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/package/perl-cgi-session/Config.in b/package/perl-cgi-session/Config.in
index 42559cb2b3..83a8b0f698 100644
--- a/package/perl-cgi-session/Config.in
+++ b/package/perl-cgi-session/Config.in
@@ -2,6 +2,7 @@ config BR2_PACKAGE_PERL_CGI_SESSION
 	bool "perl-cgi-session"
 	depends on !BR2_STATIC_LIBS
 	select BR2_PACKAGE_PERL_CGI # runtime
+	select BR2_PACKAGE_PERL_CRYPT_SYSRANDOM # runtime
 	help
 	  Persistent session data in CGI applications.
 
diff --git a/package/perl-cgi-session/perl-cgi-session.hash b/package/perl-cgi-session/perl-cgi-session.hash
index 1c5b7d2541..1dda588426 100644
--- a/package/perl-cgi-session/perl-cgi-session.hash
+++ b/package/perl-cgi-session/perl-cgi-session.hash
@@ -1,6 +1,6 @@
 # retrieved by scancpan from https://cpan.metacpan.org/
-md5  7f8983aaeb92a0ba77eca8bca6d8d43a  CGI-Session-4.48.tar.gz
-sha256  46756461c24ce7666b8108ddb96dbab612699df3012c80ef11016619fe1554f7  CGI-Session-4.48.tar.gz
+md5  9c2613f4066495195ee16cdaa9e08166  CGI-Session-4.49.tar.gz
+sha256  5fd88a830a35f54526787f036ae5e4a7d14b61c414cd29ad8631bf46e6971207  CGI-Session-4.49.tar.gz
 
 # computed by scancpan
 sha256  b9e52465669f1fc29b38ffbc4f39425654611982cbee971aef07f3070446ab28  README
diff --git a/package/perl-cgi-session/perl-cgi-session.mk b/package/perl-cgi-session/perl-cgi-session.mk
index bd9f6ccb93..b53e4839af 100644
--- a/package/perl-cgi-session/perl-cgi-session.mk
+++ b/package/perl-cgi-session/perl-cgi-session.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-PERL_CGI_SESSION_VERSION = 4.48
+PERL_CGI_SESSION_VERSION = 4.49
 PERL_CGI_SESSION_SOURCE = CGI-Session-$(PERL_CGI_SESSION_VERSION).tar.gz
 PERL_CGI_SESSION_SITE = $(BR2_CPAN_MIRROR)/authors/id/M/MA/MARKSTOS
 PERL_CGI_SESSION_DEPENDENCIES = host-perl-module-build
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
