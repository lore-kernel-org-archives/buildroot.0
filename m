Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 970BF606A31A
	for <buildroot@archiver.kernel.org>; Wed,  9 Dec 2026 18:55:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=C3hHEnYD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=W63JibYE
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7902A61323;
	Wed,  9 Dec 2026 18:55:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mhkjkVwAq702; Wed,  9 Dec 2026 18:55:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 447876FC56
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796842491;
	b=Jz9f6GmMOJXLrGqmCu75rCeMQVjYJkMIRLd02UOK/osolcRIe/eFV4etCz6oiC2h6Wfz
	 oS+Bxa658iWOeAasJSao30sxdK6H0D0Z+DkseTKXSQkb6pQkK9HIz92Mk8vU6uPVw/cCQ
	 xaMv2rbp3wfciuOA4SQgNZn2Aqhqv6ndZOBdZjILYpRaeK3tWYWDVauJOXrEm4YY5gtXi
	 E1V9kXgMz0bgDXdqT8aGL7RPjsWeaj/Uvp1Ate6WcvmS6efDNma6VwjcWQ/5Sxz/4yuXp
	 LA6N0mZhPyX/ebWvVG1FP79yBfIK7EV9SsLPRtgT47RSyYaHS7PWIdM5zTqJB/UC29g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796842491;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=EkyDyYHgb0Fcc5k+pN8xf9aJSHLKCiBbI0+Tlm3BinY=;
	b=Wrl+2ndSvtryaPcZjW5OcyiRYuZ7JffyEBpk439jQiw8FqJxhObyuTVYF13yZ2IFOvjZ
	 eSxK6br405yo7//W2XnlLvNkt6RpUMiOVrEV+jkamz6lEhG3B6sRwBgTd0+HumZ89QNKS
	 CJWudm2LESxVEqWJJ78i3wNT9Vb8OhdhBVEMqv8b4Zod/o+DHUHZHHT6tmdeSpT+5d4M4
	 o+h6cdm4LFDK4bYMpjJZqwEnC1qNbYNMJAcBDW3JvsW+ome4jyXCI+uz7JudfVWq11eu5
	 7tJbNh2hCyqLDUgmTgs9b0/W0osRVrMP8iyNkreIZjdnd8xk70RF0dcUhqnTSGGJ8Ig==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796842491;
	bh=EkyDyYHgb0Fcc5k+pN8xf9aJSHLKCiBbI0+Tlm3BinY=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=C3hHEnYDFWAUExhNoVjS6eVrOC8+vYPwUwfApH59Lm1V+i5WWn5WOysRZfGRaR2mO
	 axEsAftRk3/pZQDbaEoFrdETPFC8/v/SyXShfzK8Eq49eVjcVb1I7HrRVbE0awGRom
	 kYClp0wQLr4wJujH/5x1561VF36RUa2plGEqSdQWNYnS3aFNfxZKnAPvcgTecqwIKo
	 xS+ebPf+mecpUVccotP44pi+MxgDW5JVB+c+7uUQQpbrr2X3FRT4rbE8KR/SHklMzV
	 yJzxB3SBB2RcIacSP/NrsqUhGzZ4NJVOs6GGMUOPf5yAfUP/AWwe10yQIigdMlkThN
	 lwGGAIc4R8ntw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 447876FC56;
	Wed,  9 Dec 2026 18:54:51 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 6CEA047A
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 18:54:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 5E0A7852FF
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 18:54:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BjzlRVuV0qRS for <buildroot@buildroot.org>;
 Wed,  9 Dec 2026 18:54:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 60CAF852C0
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.131;
 helo=smtpcmd04131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=W63JibYE
Received: from smtpcmd04131.aruba.it (smtpcmd04131.aruba.it [62.149.158.131])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 60CAF852C0
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 18:54:30 +0000 (UTC)
Received: from localhost.localdomain ([80.183.149.96])
 by Aruba SMTP with ESMTPSA
 id bMo8xKC75tleFbMo8x0Ydu; Wed, 09 Dec 2026 19:54:28 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796842468; bh=Qc3QTpZNHIMBfA3sCJCjlkg6wLQ9Cc12sbdMlLSIlyo=;
 h=From:To:Subject:Date:MIME-Version;
 b=W63JibYEBxoefmDjWAsGOSIzN8fUBNUZxB55SbxT3DwBbyL/o7Nbxpz/rFPsbko1v
 5BpYjHbT0gPXeFggn0nKBA2RKRr2TTY7vT1iz6hGG527qpX0U/kpzTX09NDhGS/vGp
 /12P1IgH9CL2T61VC6QH7XO63yrera82NK4w/2pcBfiodDw7s6l53ISYqHxpfnsHP4
 ZSTWMmu7B/gVcXRPPnfBsAqcjQxLO7qaMhX8mIsNMzrR/bk5lIiF0L+VAPgCF1/+C8
 5rnQt42fPPmWwQSR/j3vpxytLDSgzsialpbwa5fRWNL4GupTZiHAvM4GmAKE6Sy1ps
 BOhLc59qLHBwg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Fabrice Fontaine <fontaine.fabrice@gmail.com>
Date: Wed,  9 Dec 2026 19:54:27 +0100
Message-ID: <20261209185428.22225-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfFSwZafvrwPJm5dn0mN+5D0dXFsXKdOIruzmEmp44t06K0s5Zgvz91zct984UJjj801QR/B4S1j9fqbOBgIPdWlZOHnlZ002KBDPIWwt5KGV3q7CsORI
 Ts2Y6+4yInHg0U7qu0yMfSL2M1CxbpGaA7v01qTOi7CMFH5Zq86+yXJda3BNbQBCxKMNgBWXd/OKi9DMLvkWkSMGMZlU1K8JGYiUGIAYnN5R7e4xqttIGfoY
 HI+VqZFI60Vzyb3wuI3TEef6Ln/TVcE3D3HlwNlqUVVggDODruiQVtFSE+gKtYYcS6R4qIYKVB/abWPmJcildg==
Subject: [Buildroot] [PATCH] package/safeclib: fix build with uClibc-ng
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

uClibc-ng exports isinfl() from libm, but its <math.h> only declares
__isinfl(). configure only does a link test for isinfl(), so it sets
HAVE_ISINFL and the build fails:

str/vsnprintf_s.c:558:24: error: implicit declaration of function 'isinfl'; did you mean 'isinf'? [-Wimplicit-function-declaration]
str/vsnprintf_s.c:558:24: error: nested extern declaration of 'isinfl' [-Werror=nested-externs]

Force ac_cv_func_isinfl=no with uClibc-ng, so that safeclib uses
__builtin_isinfl() instead.

Fixes:
https://autobuild.buildroot.org/results/cb3/cb3eafb317d4867b2213fb48ecb474fd558905e6

Assisted-By: Claude Opus 5.5
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/safeclib/safeclib.mk | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/package/safeclib/safeclib.mk b/package/safeclib/safeclib.mk
index 6478796a7e..593dc43173 100644
--- a/package/safeclib/safeclib.mk
+++ b/package/safeclib/safeclib.mk
@@ -16,4 +16,11 @@ SAFECLIB_CONF_ENV = CFLAGS="$(TARGET_CFLAGS) -std=c99"
 # BR2_SSP_* options in the toolchain wrapper are used instead
 SAFECLIB_CONF_OPTS = --disable-hardening
 
+# uClibc-ng provides isinfl() in libm but does not declare it in
+# <math.h>, so the configure link test finds it but the build fails
+# with an implicit declaration. Fall back to __builtin_isinfl().
+ifeq ($(BR2_TOOLCHAIN_USES_UCLIBC),y)
+SAFECLIB_CONF_ENV += ac_cv_func_isinfl=no
+endif
+
 $(eval $(autotools-package))
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
