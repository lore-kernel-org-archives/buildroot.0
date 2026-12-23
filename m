Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66B2F606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 12:31:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=WuMcZK39
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 263C980E67;
	Wed, 23 Dec 2026 12:31:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id R_ifoJkEYJlh; Wed, 23 Dec 2026 12:31:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 38D0180F59
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798029073;
	b=dzDPbBDo/cUOj4HUURaiog8e61p2bkwdexASgt0GtVtJCt2vh/ld5ZMQfAUT9AI77uu2
	 ys/9kGK/qe9ZOcIf/OrHiOw0fk1EhLU3m6aGQcNRQsjINzGQk77PMML96y3+O06DNCZ0U
	 4QYSXYiYkxvfFk2tP4+rsC9VaJgaxgyybMg2RsHRj3iPjdms0dQnsri88TCjxrigKZozE
	 SiRKyQpca9Gjm+mWy09ak57XB2RZJZjp0gQiDmKYduqSz8gHybj0+JlV4lEGU4ddzRxCm
	 sUSI5jockKY+/oft2wBrY8uT9d8rHf6Z11/5iAfjT9ZAAcXmlIDwYcqM1/sYozYBhTw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798029073;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=23bqm1Q5MA1wI+G4JjZHOyKqR7lWYxSvEiGqj6z+7/c=;
	b=XryKqHUgyf7cKFrE0F1Wl1lsZH1156Eic8E7JORJTNDPf0JUtznXuOtzRjjOtj5gl7Vy
	 U9hTAfbKyCnSupcWus/mbSG64obU4wjRepBizyfmjzUUyY5iVwvrnu2CAldhFaZ5M8a/2
	 fl3OzBg765nB8qw37QR2pie6DDmsNuCUUxuFX7w1TMHzid2IBXS1kn7QbAZytnFoR1Oc6
	 Vnuroe8tvbfm4r8Uqa2D3Xi+f/2AhVDVD8kF7qr9i1EpQ4AaxbrQpc79FwTUN88NKH5Xy
	 GBoXBHqcJ6R+QlZBBWh9cuMtlu9/3uWXZ0Tlt/Z3RzaQtp1VRjEIyhWV/sVldFVs3kA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798029073;
	bh=23bqm1Q5MA1wI+G4JjZHOyKqR7lWYxSvEiGqj6z+7/c=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=WuMcZK39Lc0Iu4QXAjbuQgUmJxXmzq3cbfcpX0ReFKAhCl1o5un1SkALCumtg7KCC
	 /RlWIDpgFu7iF7foAS8t64T6e+XKzPCcKoyt8CcoFSgSPi32QzQrWxfowWpVLoUZbY
	 xivRWm85n9pocGkLgKlJ2t4qbgccNI0mJRmkDlSsIw/T/sMdcOYVon8UHTCPAWm3Ng
	 UV0Rq74Ivnby7y7lybBdhpSN5aOsTlDdlBn7TAd9qpwdn9Z7akPIo6s1rVcsCvI+Jz
	 1s4HtOLxYJB9PTu17aRLk3jNm/RLhyeNORR4Lzx9Ohh6Zupz3oKLXOCK30BqPqJA+i
	 ZmQL49RfbbToQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 38D0180F59;
	Wed, 23 Dec 2026 12:31:13 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id B48451A6
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 12:31:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A5C2F80F5D
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 12:31:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qAYIRXDD4gc2 for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 12:31:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B6A7280F59
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B6A7280F59
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 12:31:10 +0000 (UTC)
Received: from bubutux.fritz.box (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 6D8A72C81FF9;
 Wed, 23 Dec 2026 13:31:08 +0100 (CET)
To: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 13:31:02 +0100
Message-ID: <20261223123105.616337-2-buildroot@bubu1.eu>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223123105.616337-1-buildroot@bubu1.eu>
References: <20261223123105.616337-1-buildroot@bubu1.eu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 2/3] package/python-dateutil: license is
 Apache-2.0 and BSD-3-Clause
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Marcus Hoffmann via buildroot <buildroot@buildroot.org>
Reply-To: Marcus Hoffmann <buildroot@bubu1.eu>
Cc: James Hilliard <james.hilliard1@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The LICENSE file is dual: contributions after 2017-12-01 (and
re-licensed ones, see AUTHORS.md) are Apache-2.0, the older code is
BSD-3-Clause. Reflect that in the package metadata and add AUTHORS.md
to the license files.

Signed-off-by: Marcus Hoffmann <buildroot@bubu1.eu>
---
 package/python-dateutil/python-dateutil.hash | 1 +
 package/python-dateutil/python-dateutil.mk   | 4 ++--
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/package/python-dateutil/python-dateutil.hash b/package/python-dateutil/python-dateutil.hash
index c127582376..3a406fd9b5 100644
--- a/package/python-dateutil/python-dateutil.hash
+++ b/package/python-dateutil/python-dateutil.hash
@@ -2,4 +2,5 @@
 md5  f4888298c0f2d5239c85c6457455a975  python-dateutil-2.9.0.tar.gz
 sha256  78e73e19c63f5b20ffa567001531680d939dc042bf7850431877645523c66709  python-dateutil-2.9.0.tar.gz
 # Locally computed sha256 checksums
+sha256  8747ac728d6aa5d1f66949b9f57513f0be05080c8ff0d3be26ffb94ebb4d437d  AUTHORS.md
 sha256  ba00f51a0d92823b5a1cde27d8b5b9d2321e67ed8da9bc163eff96d5e17e577e  LICENSE
diff --git a/package/python-dateutil/python-dateutil.mk b/package/python-dateutil/python-dateutil.mk
index a2f1620b9f..9135f884ee 100644
--- a/package/python-dateutil/python-dateutil.mk
+++ b/package/python-dateutil/python-dateutil.mk
@@ -7,8 +7,8 @@
 PYTHON_DATEUTIL_VERSION = 2.9.0
 PYTHON_DATEUTIL_SITE = https://files.pythonhosted.org/packages/d9/77/bd458a2e387e98f71de86dcc2ca2cab64489736004c80bc12b70da8b5488
 PYTHON_DATEUTIL_SETUP_TYPE = setuptools
-PYTHON_DATEUTIL_LICENSE = BSD-3-Clause
-PYTHON_DATEUTIL_LICENSE_FILES = LICENSE
+PYTHON_DATEUTIL_LICENSE = Apache-2.0 BSD-3-Clause
+PYTHON_DATEUTIL_LICENSE_FILES = AUTHORS.md LICENSE
 PYTHON_DATEUTIL_DEPENDENCIES = host-python-setuptools-scm
 
 $(eval $(python-package))
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
