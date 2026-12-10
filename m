Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5ACF606A31D
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 21:43:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=rNNT3aMM
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9C802810ED;
	Thu, 10 Dec 2026 21:43:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LCEbO2HQTqFt; Thu, 10 Dec 2026 21:43:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B6E60810FC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796938987;
	b=W9pBhKmy6GDAyV//C8yudMNGoZbzry8DTYXTfgKXaO/iP+tnOArJvEeFIrfpRB41t+gj
	 9qtxyKLxnTLQCOmzB7eYpJ5hYBhT76yPC3oM9tB2TkI5JeKeEduZ9coSCSergT4iNedqs
	 jpMiaLxtHfp+7PY15mRKavFF45Af3WzMu8zFU2kksN0BkgINCWO0ZAN7WcLpOl+LKrmz7
	 u7dTudQK8D+Hcf3x1XBKIFGCmXTEOJcr2sba9aLmNy8j/6HpH4w/QO+Zve92Bec58fVYD
	 rsVnrnvPH1vfIXDW0SH+SCgJvTSknEUlU2LOXbMYxHDHTMTyY2KBLwSjaHyRWJbWjXA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796938987;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:To:Cc:
	 Date:Message-ID:X-Mailer:MIME-Version:X-Provags-ID:UI-OutboundReport:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=NUBBhLlbphWMBOe3IRDBLzJJpdxy/6T9VY8u9I+d0RQ=;
	b=TKe48Y/FWrlKwqThkvt9P0l7EYZDB480RaB2XTAoRF3QFvqrjO12H79gOI9+sdCI1ElQ
	 kMQa78Bg6fh+32VVAqvFkoumQ5QYMA5noldxK3sYFhIOtIxEecEYLtCGlYMC9lznrEOsF
	 Uh9aft9wYEJmgVR5ffpEi3WjFzbGQkWcgESazAgJ0RnDc3/hMzbN3exUADiM2Ht6O2C/S
	 SBYWgYHFftRUuqn/zz0r7pnuFXCc1+m3gUky3DNYDwPvVZK6C4/rbIUScw3JXLtlXXGAo
	 mOyjrA7FycCvAN/DpVFGnEenlFq7cj73w+YZtRLdVhjTsYExpojY85mds//FugDp8+w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796938987;
	bh=NUBBhLlbphWMBOe3IRDBLzJJpdxy/6T9VY8u9I+d0RQ=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=rNNT3aMMU6g7oPMde2H8KZ6HH4VPjqU5Prydxdds2YcSu7xXOpspq9KlEujlEj4bE
	 3ghF3XU3WuY+2oUHAe8tz7A3HsvFgvj+/bgfKnfPZvbben/GRPggddvHrbGZHZmtxy
	 eOTzg7/Pc6X+Eqao01KaiaTpbCuqYig5EodxVUy+iAXUP6oC4dlHg4VtKFmUPXEGiv
	 tMQ0KOMkWPAKu2y8+mUFJ/d9XWrok20gkpkbsE5zhmrmKYvFddHaIjhlU+NkQNZcr+
	 95dencJy/u2AVf8ijEbULo6q0sL3JV3EkuBsf69O0ze/yBTmqgeqcbRKentloQ8ZZx
	 jM3XGsZDkdvCg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B6E60810FC;
	Thu, 10 Dec 2026 21:43:07 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id DC7F52FF
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 21:43:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id C20A740602
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 21:43:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4EAVbZcqm5Wb for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 21:43:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 31C20401FE
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.15.15;
 helo=mout.gmx.net; envelope-from=ps.report@gmx.net; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 31C20401FE
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 21:43:02 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796938981; mf=PHBzLnJlcG9ydEBnbXgubmV0Pg==;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.net;
 s=s31663417:rsa-sha256:sHeV3ADbRgJkubdeZ5TPSA8T832c
 9hOhba0TY8YDmM+MmDAK6p9xYB1L8U0VmekIX58JhhVqq0mhTf6k7zhtXiNCYYO5vMS1lwlIc/g
 YuHs0tU594V08YllExpI7IEwRht095f5CQ7F+rPSq8KmXUrPM7BeNb4D56piq9bzbVNF/O1lcO6
 JUTQi1B4S+vxqrG8e9iA00Sfa4azfVqsn7Y+NvkwIuw+Q97gGYUcWn3j48fDqWkmwUIFm/h47nS
 ZLRJUr2L7suVTFgh9/cXoaSEeIbGxCP/I8jGl3tlUWmJW0Z213iqRd9X9a526lxZIDGZ2DPhtMu
 Vy9Ic4RN2MVTaw==;
Message-Instance: m=1; h=sha256: LCCIOSWfibuiGYwSjZwHolN2VuV7R7REjOcaSXf3Ugs=:
 C0dtoMMGQlyeq6nedPNlKTqhv/2Qpi2EuNSjCYkcgdI=, sha512:
 VVhOhNnZ+ZTDKkSwSu+dXgD6dj97LjN4EZkzIChIGdsS27pJjTRv/CqZ0LkxHFMjpf0pQn+gUuShrypXqoCiRA==:
 6jB4cjwmEuv7Ry3WyZvYaQMnNVnMdlafYvZORcuEQ4ubkNPnkZshn6NMlLXvGlQsZ1myOLM1kisiIEhmGqIQuQ==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MWRRZ-1xupGf1tRT-00NiW4; Thu, 10
 Dec 2026 22:42:54 +0100
To: buildroot@buildroot.org
Cc: Bernd Kuhls <bernd@kuhls.net>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Marek Belisko <marek.belisko@open-nandra.com>,
 Simon Dawson <spdawson@gmail.com>,
 "Yann E . MORIN" <yann.morin@orange.com>,
 Peter Seiderer <ps.report@gmx.net>
Date: Thu, 10 Dec 2026 22:42:43 +0100
Message-ID: <20261210214249.2200055-1-ps.report@gmx.net>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Provags-ID: V03:K1:/eQB2WwI+lA304CIsM2NAs6vPblefqMUS3vjsqaPr94EYFUfFKz
 9Hh7AgIVM578PG+o7a/ktI92Kct1Ty1ef3FX3HrjBoH/oil9xU9LCvPzFVyOfxBjSf4SlU3
 o7TDrPdE5Juft5K4NRJ57Bfk+yLkaUQmgaF1APTA8YlB+n1dLuL0ebvZLtnKgpAQdcHC827
 fYlvTfYZgpE0uOpFroNTg==
UI-OutboundReport: notjunk:1;M01:P0:xJAXTLC0/Bk=;hcJkrnlGqYZE9fPxGhDBFJoJevd
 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
 dTCRZwP4tRyQ=
Subject: [Buildroot] [PATCH v1 1/7] package/dbus: security bump version to
 1.16.6
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Peter Seiderer via buildroot <buildroot@buildroot.org>
Reply-To: Peter Seiderer <ps.report@gmx.net>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

- bump version to 1.16.6 (for details see [1])
- fixes CVE-2026-143951, CVE-2026-143952
- update pgp signature key hash

[1] https://gitlab.freedesktop.org/dbus/dbus/-/tags/dbus-1.16.6

Signed-off-by: Peter Seiderer <ps.report@gmx.net>
---
 package/dbus/dbus.hash | 6 +++---
 package/dbus/dbus.mk   | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/dbus/dbus.hash b/package/dbus/dbus.hash
index 3e4ee0d3e8..1ca96248cc 100644
--- a/package/dbus/dbus.hash
+++ b/package/dbus/dbus.hash
@@ -1,7 +1,7 @@
 # Locally calculated after checking pgp signature
-# https://dbus.freedesktop.org/releases/dbus/dbus-1.16.2.tar.xz.asc
-# using key 36EC5A6448A4F5EF79BEFE98E05AE1478F814C4F
-sha256  0ba2a1a4b16afe7bceb2c07e9ce99a8c2c3508e5dec290dbb643384bd6beb7e2  dbus-1.16.2.tar.xz
+# https://dbus.freedesktop.org/releases/dbus/dbus-1.16.6.tar.xz.asc
+# using key 7A073AD1AE694FA25BFF62E5235C099D3EB33076
+sha256  b22886548ec21a2a8347b47f32f0b97ec911c4cac86c421dc1e9ac52ed4d354a  dbus-1.16.6.tar.xz
 
 # Locally calculated
 sha256  150e5d08e1cb5e62b65967d7931acad2c42d98ec1bbb584bebb01921cbc853c2  COPYING
diff --git a/package/dbus/dbus.mk b/package/dbus/dbus.mk
index ef7cc767ad..e933733861 100644
--- a/package/dbus/dbus.mk
+++ b/package/dbus/dbus.mk
@@ -6,7 +6,7 @@
 
 # When updating dbus, check if there are changes in session.conf and
 # system.conf, and update the versions in the dbus-broker package accordingly.
-DBUS_VERSION = 1.16.2
+DBUS_VERSION = 1.16.6
 DBUS_SOURCE = dbus-$(DBUS_VERSION).tar.xz
 DBUS_SITE = https://dbus.freedesktop.org/releases/dbus
 DBUS_LICENSE = \
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
