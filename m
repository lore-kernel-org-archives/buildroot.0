Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B7B3606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:02:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=VewTPwT6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mcSNUo7x
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3127381087;
	Tue,  1 Dec 2026 02:02:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0jYWsVpfWpYq; Tue,  1 Dec 2026 02:02:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 50E958101A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796090548;
	b=aoppc9UY67Hx/cn/FU67uCuENYXQpSIaKXl1F7izJqE0T3crtg36BxoR4StBFmLoqHZj
	 /sE5k0Ri9TFJRPrFftb77AdakqqljVi3JLeoTaUN37UK6PubM5snkasu94VDd24cZuLs5
	 A1GJ94RDjjQQEHy2gX9xH0kqTY3reb5glD4qwvzYzRceP/r2a3cRJwKF+LOKjaefNpR3Q
	 PWemG26YdDFboqxK17Nu1DfemVabFQAtGhNsGvaGsTpDhLyyHsHLvxkPNqCQZAQpIS5Zk
	 nxMMXPWAPGAxA76HEdueS+DI9cCM8HKNhKerR9HhQRYCW+BOoEEtkxRHCCl0bOy9oVg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796090548;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=6JvS4x7XEvOaTDmnrIvhe+9WYcrpHmUPdkTCVfv8ka8=;
	b=eNHMLJEyhrE2LwUlq5R4pKdpwmcYAl/l0xPXWdw+w6+f6Ys7xkGdl3iePW8GBgu1Sggk
	 W8UsUP/MmbHUnRsB9qKIqLCWzdKHE+m/qBUbC3UghQ7vQtuC8aNszfa9uhlG+jlAXBkVP
	 p5r8zHol6aD2fPRRJQyhHrJ2Ecfr9eQuuID12VQTUf6wnXVpMXADdCFYCy42wN01KPVYm
	 OCn5ugU3O4dcJZaRGdJqk+EpaWwh/5/sHrVCJqetpkvrvXOJoVFGrLtjuu9yV2I/Piiu1
	 M7wFtGSB8TOh0QKe8srTQmgs9bZ0QRs0wmT4iburB3sRB39EDvLX9NZ26IzQRhEdraw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796090548;
	bh=6JvS4x7XEvOaTDmnrIvhe+9WYcrpHmUPdkTCVfv8ka8=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=VewTPwT6rJRy580IQ+Mh9ypRXbIbYscxEUVrjDBJoaHx1jBqHen7xTZC343F1wjf+
	 9tM6kf5K0qcBAl6+HAJYrP1c5zHDbNEqtXBlE7rOCPmTX8YMFwqsw0bedw/fQs7xzq
	 fON9LjOBLLJLfHBs11y0tqva8wPt1D3Iitd0Bpp48fERqy9abP6Ys36GUtklMzMAwy
	 WX+jPe0jeohawMnGAeGTdnY4TUjBO9YN+c4mElNjgyFF9VEPdot42D0OfpwEW0yWXu
	 g8j4D8CSe+oajsafD0cAb2h9AtSRqfAjwg7oqgqWVw0zUhuSMp2f2w7EyvWa9trxY/
	 ASjo9od+Z304Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 50E958101A;
	Tue,  1 Dec 2026 02:02:28 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 81530325
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 73B514074C
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ARoNe5zB6c66 for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:02:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 89E634074F
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2e; helo=mail-oo1-xc2e.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=mcSNUo7x
Received: from mail-oo1-xc2e.google.com (mail-oo1-xc2e.google.com
 [IPv6:2607:f8b0:4864:20::c2e])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 89E634074F
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:20 +0000 (UTC)
Received: by mail-oo1-xc2e.google.com with SMTP id
 006d021491bc7-7190d9bdb2cso6838029eaf.0
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:02:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796090539; x=1796695339; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=4Nln1ey4TuktSS/L+73K6+Pe7Q9syI2Ku0UfqWf8e2I=;
 b=mcSNUo7xtE/VN6qocVUURIXI9+dxU21K81tIA5jHh3QnFfHgwrvlfIuV5t4XBU/Q4E
 nbcagNqlzVa/cQ3OiA3CSdSr2VaIEnyFduPnyvgrH3nfLUVe2UXjb1HxCsDkwjb53Wzb
 j/uE9IQJTaoDT6t8pNKidS6O9/fmRyzpkiHe2cha06crI7mn2qosqFc5IUKVSwmIFXY7
 kxUzt44SkRWrPd3YRNyYrhms/FY1D0EIqkizuDQrP0nscRLO7GmAnzFKjx0DV5wJOEQZ
 +ulwXUbFLdtx4g5jPDmx+HSTJxsWBl00LCRCeZFT1HVNl2X1YST6iFtyWeU7DFX1710D
 uwtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796090539; x=1796695339;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4Nln1ey4TuktSS/L+73K6+Pe7Q9syI2Ku0UfqWf8e2I=;
 b=1ttXHlHKKQxEwd8WBJ/uAtzPX1OkDXMKaL0oj2soERu3xaD5CRr+yItCnkTY6O7hkl
 NYQhAoSPqhGU6eBuDh5V6KIfdKmLPYGd1DMOfoPGnmc3Zskka7mTw3tjE/WiykufF5d/
 Jguw3AX5nCtswuyZK5HzQbrlFVRgTgYmEnntRl25ta67A4Dyo34pnGq3CFT7p9xBlOJX
 SIFNTnPTautks1Zyi0RKWyDlSlkXot0KnQxG9la5RLrwnSKF3Mz/fMKybTs/GgvwuBw+
 4ktq40gL5FTurbbxDE8VK8pgbTe05sKuIIPiigsQgXPGM0vya0A60ti2ojnkTvac6aOF
 svyQ==
X-Gm-Message-State: APuU4Z8wb+/w6bQYbKs1uqXMrDYVb9N0SoNVLvtvVF7ysx2gItKSQ0hO
 TOWn5h++XSypbObRMawCsa0GpwnBT1WoVTG3HJN7/OytKglMJdTrFHycC24rlt8jWiI=
X-Gm-Gg: AZFdTZcVCnadGIPEB8+R87B9ntM3EEbr7n4layLZH5hluhcLcWnzrs8ow1l5zDPHRiD
 z80KkMLuqKSzLRY3thXbRNd6g9Qa9FkQJDGV9oS0WqrsAsJ9FmhybRyRaKAMD3Cb6U8o9MdfpcG
 qC82ODDW0Ak7fW/s6+9W57N+7vMVgs/Ek8GhVmHNso0B5+a/pkanAkRPvcuE97mNUHIDkBZQKoh
 4giu2yHpFG8SkqIvE0EY6dNaO/0RQSTfibD4UhLCKnyW9tPkqQOl2MarZFbXirG5kcDtorRmKbE
 W6FgI4uYVel6eZGj82OmPcuQgrxsoWWLGZgZXyt1snUtnnX6V871yP2lEIkiOL4fTsOALqJ3yPF
 NOdTpcnR9DQpCLISAn3gdjZrGPe59eoX+hPcF4eFehCzi8LQJXBRWulTMXVAqoaMCe/xUYWLTtL
 ZQywejxCKC2BYhb9MLg+eoModIUEzhXheAgE4H/flK0Fjc+DjCRo/LPDJ/OFcADkjdtEdS+67Sd
 wVaPLRbcqANpD2IjSWsdkmJ39DTNAPj4Nf2mJKZgd8iDIcVC5UspVSvAra5/FaEHdxeJhR0ndp5
 GOj7BwEMAp8HXM6YVkFIEU1dCWn8opGCG9pAyHMts7KfXugThx0W/BnaBaImDnQZ01oEURL1SMG
 GhSbASattPRWS3z/ej5TdmakuEYVsQ/zDSEhE1GTGobjOrwhPojdDPFWe8GF3XMj/M9zk1VwRim
 wJYJ6bzBNcnMJueS8ru1ErS4c4Pr/BmbfcFafhFOkrDRTxvJ+2dEitpFQhK3kuZimNKnUqUFItX
 JGDd16KfVjXkH4n6ynkAc7BVA==
X-Received: by 2002:a05:6820:a288:10b0:71a:f35e:584c with SMTP id
 006d021491bc7-71b39523ff5mr21076743eaf.43.1796090539151; 
 Mon, 30 Nov 2026 18:02:19 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc5ebdc0bbsm29226316fac.6.2026.11.30.18.02.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:02:18 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 19:00:03 -0700
Message-ID: <20261201020116.1873731-38-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-pyqt5-sip: bump to version
 12.20.1
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: James Hilliard <james.hilliard1@gmail.com>,
 Ralf Dragon <hypnotoad@lindra.de>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	TVD_SPACE_RATIO,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-pyqt5-sip/python-pyqt5-sip.hash | 4 ++--
 package/python-pyqt5-sip/python-pyqt5-sip.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-pyqt5-sip/python-pyqt5-sip.hash b/package/python-pyqt5-sip/python-pyqt5-sip.hash
index d09a28a7bb..04d7a35462 100644
--- a/package/python-pyqt5-sip/python-pyqt5-sip.hash
+++ b/package/python-pyqt5-sip/python-pyqt5-sip.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/pyqt5-sip/json
-md5  0e5e480e619f926f1368f176838d4272  pyqt5_sip-12.20.0.tar.gz
-sha256  93e0622791f8d22cd4a32a29edfdd2ef6d6680f4c47f59b03ebf1c5da3c3e896  pyqt5_sip-12.20.0.tar.gz
+md5  a1e2d9419650a9b968a4b51724c17b01  pyqt5_sip-12.20.1.tar.gz
+sha256  b94f0c7cf8f6335adb90aab1981756c94e1250854dbcc209271ba8c058c4ddbb  pyqt5_sip-12.20.1.tar.gz
 # Locally computed sha256 checksums
 sha256  3e6f5b427c36f94ecf86bc01698af7030a1ed6eb3748110d5dbb8d142d804611  LICENSE
diff --git a/package/python-pyqt5-sip/python-pyqt5-sip.mk b/package/python-pyqt5-sip/python-pyqt5-sip.mk
index c4ff9746c2..f824849145 100644
--- a/package/python-pyqt5-sip/python-pyqt5-sip.mk
+++ b/package/python-pyqt5-sip/python-pyqt5-sip.mk
@@ -14,8 +14,8 @@
 # recorded in the PyPI source file "sip.h", in the SIP_VERSION_STR
 # macro. For example, PyQt5-sip 12.15.0 was generated with Python-SIP
 # 6.8.6.
-PYTHON_PYQT5_SIP_VERSION = 12.20.0
-PYTHON_PYQT5_SIP_SITE = https://files.pythonhosted.org/packages/cd/ab/835df8e6fb06a618a4b8664765c5598e933c8113e90448e294549c9447f7
+PYTHON_PYQT5_SIP_VERSION = 12.20.1
+PYTHON_PYQT5_SIP_SITE = https://files.pythonhosted.org/packages/e0/5d/778b6bb5d65c32e40ab8bd2b40e218108a31e323c5e8c026895da7833444
 PYTHON_PYQT5_SIP_SOURCE = pyqt5_sip-$(PYTHON_PYQT5_SIP_VERSION).tar.gz
 PYTHON_PYQT5_SIP_LICENSE = BSD-2-Clause
 PYTHON_PYQT5_SIP_LICENSE_FILES = LICENSE
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
