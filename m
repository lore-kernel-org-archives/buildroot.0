Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49C15606A335
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 11:03:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Q2410+P9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=ZXW4VkqJ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2186E80C3B;
	Tue, 29 Dec 2026 11:03:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id s3NPJjzOFZgv; Tue, 29 Dec 2026 11:03:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 2D69F80C55
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798542214;
	b=aPZxsFaSomSD2XmgAcHqmjQYX/97Mu0lRAVn2OMwtHmfW7VjBDe3JQsDtNVhtNO/b/c3
	 tMLvCt+862WS1OZJ7+ZYb1kVyLZG7MgwHskGOt0Nr0qFgnxxSPY0aQo+3dBFlbH3yFnMJ
	 XobbSwRx1Ct2OXXdqxQqOljQwChepxvHmlrDAxFWxVPVrVkIV5fL1nRcc5q5Ba66GcUqI
	 fZr3ysTfX0i9yINjsV+NrP4F77qhDFoB51apmXsdux+MBoXs3IR5gjwk3r5q0GtHNL7l6
	 vfeeoI/1/WPf7PlsduuGzRTIqJgPIzmLCP8YNaRE7BL1t4vjV1yfC09PpszXcNFe8IA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798542214;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-Id:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=2JUKG1wMqaIBOwUdU6mJN7X3dX3AJLR/rFuB2S0r864=;
	b=UevjLUs9eQuJgmHrrq9hQD165cqdTObBEMB8flOdR27KHpk/3Z2pZobWI6mcfuSAeJsk
	 OcdrQc3qMFXRiVH2v66UUGZq+UzAAM1QuT2WdY+2MWx6mJYO3cjtoAkcCmUvKC17c1ZJN
	 EOxdAa/i2m0lfZ9PqQI5Zfnk40TdCsC9C0Oc/DNPeVn+Z6cEFetw09vLhqMRJ0Rvg+KNa
	 48gHffqn/memQFxHjD6Sdxc+faW1UdpjpEJS6jFyIO0ERoxipmvYugiIRpPQIeHHgXDFm
	 ueYfnbXbBDiTWDmi4n7NtWFCGHsSh/gY+ImB6cm+Lv9Yjhbfh3glqOeloIjjnY7OmUg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798542214;
	bh=2JUKG1wMqaIBOwUdU6mJN7X3dX3AJLR/rFuB2S0r864=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=Q2410+P9GRuj+YirbMMqtAzANiKmghDGfDCm2+Wab8YyaGNR7iYl+rwil8FNQ422/
	 pKM+3L6x6xXpagsZUSOXFK3uH+J22relEjRmRS6SIz7UOE9JhiAiICZYaqz9DEvX/1
	 VxPbNS1r3bIkgSIbUQUQpahT7k1ONMTEUwEFj8d8EH7e8TJ5UqP6x1cYJGNe+NQCcA
	 gFmQduGMv7bS0NsD88vQyKaQol4AR9VKeYAjzS4HYpSM1jMi2L5hAZ8osruvgQah/5
	 zOTHzLJVI8kuxttMbxveh8iKSvHbGEM3rrbeKoLAZzyJbuYy/V4wGpXCeeuwaz+tpd
	 o3TfM6hNZq3Ng==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2D69F80C55;
	Tue, 29 Dec 2026 11:03:34 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id CC935A0F
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 11:03:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id BDF2A40087
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 11:03:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rcQ24fdjPZu5 for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 11:03:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org A2E034006F
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::635"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::635; helo=mail-ej1-x635.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=googlemail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com
 header.a=rsa-sha256 header.s=20260707 header.b=ZXW4VkqJ
Received: from mail-ej1-x635.google.com (mail-ej1-x635.google.com
 [IPv6:2a00:1450:4864:20::635])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A2E034006F
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 11:03:31 +0000 (UTC)
Received: by mail-ej1-x635.google.com with SMTP id
 a640c23a62f3a-c56b64846dbso1114218366b.1
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 03:03:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20260707; t=1798542209; x=1799147009; darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=FNQO8F6j/GAPX5pt4fWKzwGzRw4R1z3MuNio81tlxFI=;
 b=ZXW4VkqJ6fGzKqqS50g7VNkPswdR9cddWFJMLpCaCZHIjhKeo2rg0tf75NTwypkDFn
 aMh2OeC8vs0Yf+WZkq6Dn9BiX+BUDP+6dFknQAlUinKjbNqyDd4xBw/rnXvLwPtcT5BV
 BtjdB3J6HgoYNJiV9PsPR5t5XzDFkDw0gqM0Hg8ypo/DkbAxoIIeKtIffyqSJq4e8E+S
 yBL5SBuBUEI3QsK+xstjj5qggvhMV9ZRPO5roFDigGcfhjN20BGT0O0AOB26v1geNAHI
 cokjPPbBzc801ki8e1tPKHj/xGcnAY/DIZmIImP48l2QCYN2fDmnRD172POfM/ubLJUV
 CzJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798542209; x=1799147009;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FNQO8F6j/GAPX5pt4fWKzwGzRw4R1z3MuNio81tlxFI=;
 b=eIan72PPcbbnPfhqEiK+A+nft8HemI7fhp3d/zlOyy5FPUnhyOu7wOZmZZ0ELv/xbF
 z6grnZcMppsMMCHNlWD7+eRE9rDo8XKkRxpIJndZB8ryo/0j8zl2MLfSLFofTXlmxlr9
 MZ378og7L4om8jGggn/aw4KdWV+d1qlNvZbPR0Av4vDX3OuoAYbguGR5cUYRKLKN9btG
 dxkGQcYkRRZVRWq+DAP5VIkJ4yEMvJnBfELd3s7UFgJHAUjXR1u1mBvFjq6cgAeuOdMv
 TPyiQN9+Ylr1m09H9PevzfjGsbGLtroo57AmJOZKNEajmUpEzO76Gih8nUN4+Ns3i3qA
 HWXQ==
X-Gm-Message-State: AB4q+uG6PluZydDWGVQc03+BPpLUL4v0ZaB7RL6kklknv9pJBB5l0b4v
 bxvlSN2dpZO5JirJSW3StALOn0DliZmPYkhbTntvsZsLZIns9gaqUz2z80APqA==
X-Gm-Gg: AZFdTZfm93l3wLwZbZLO8FWs+DTUyYFayeS0TWWF6JUthAD4jhYVcYU78Tu92lYIWGB
 TQgjSbSXQy4SXRVPV6oqS2o9PlFLetsZA42DfZj0HVQLEpnJaTIrlFiDS1bsw8zSniBpGrW03jz
 LvFrooAH7YyZ+H2VK3j8ZgVIZzuoNrsxC/7j93RIkqEigBwIxJNKe2jSKXm0hmYI+L9tBag4ga1
 aT1yOxtJepPdHbC/QOlEOKvWfT/uNasZJb4yiL4XgoplE6f1+G8sGDuw+jeJd+cWH/ElI8t/8AQ
 7prAK8WaqUUL+fNxOVDCboYmR/bM5DEFGUa2RVhExqrhIudFJIN2Lig5RaY4n4JqY/mVqXaIQ1C
 9vskurPNYf1mh2VowVH4wRenkm86irPrhblfxi3Vni6jWPi7ezG4qOWGVElAgTGWaMbYirxrPJG
 MM7Mk+tDJFB7aznD3MMHO6XaQD5fuPcC7E5Yb2uqRZHaYsoDNQhl+gsJdd8MFYME0jLbQvz0VvX
 kM4umzMIm4q0RYNYn8wsZZGDebL+9h7XlZNHkFHdtZfp9wc7V64r/IykX6vMVWbfwZ/GA/cY0lb
 cKxjbbv252xqG5MjvHbwJ9IzMJGT/zXT2BECaawyzsS+ifCdbMbNg6wVMJ53FIFgI1eYDWDl32E
 y0H/xLid9yvfBlpFxPtB7/+Djdmzy0Q==
X-Received: by 2002:a17:907:960e:b0:c59:ac30:8d34 with SMTP id
 a640c23a62f3a-c59e126cfc1mr1389259366b.9.1798542209393; 
 Tue, 29 Dec 2026 03:03:29 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a43eb7dsm871580666b.9.2026.12.29.03.03.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 03:03:28 -0800 (PST)
From: Yegor Yefremov <yegorslists@googlemail.com>
To: buildroot@buildroot.org
Date: Tue, 29 Dec 2026 12:03:27 +0100
Message-Id: <20261229110328.3920506-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 1/2] package/gensio: security bump to version
 3.0.6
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
 Francisco Gonzalez <gzmorell@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://github.com/cminyard/gensio/releases/tag/v3.0.5
https://github.com/cminyard/gensio/releases/tag/v3.0.6

These releases fix 33 security issues, see
https://github.com/cminyard/gensio/security/advisories

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
 package/gensio/gensio.hash | 6 +++---
 package/gensio/gensio.mk   | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/gensio/gensio.hash b/package/gensio/gensio.hash
index 7cbc4fb9ac..0fa16dca2d 100644
--- a/package/gensio/gensio.hash
+++ b/package/gensio/gensio.hash
@@ -1,7 +1,7 @@
 # From https://sourceforge.net/projects/ser2net/files/ser2net/
-md5  43a826835c044dada38a7fba6ae2afbe  gensio-3.0.4.tar.gz
-sha1  76cb782125140db9d9f3c0bfd810c7b94d084a50  gensio-3.0.4.tar.gz
-sha256  e28c24fc5d9f3cb90005bc008fec8bb8eedce503753024ab650bed0ac250cbe3  gensio-3.0.4.tar.gz
+md5  c81d5a21d68240b4a6f50e3043e22b50  gensio-3.0.6.tar.gz
+sha1  a666faea4b9a89bcbd898fcdc0d67df76216056e  gensio-3.0.6.tar.gz
+sha256  1a7db1e1182ccef44dd04fe0cc9ef333bedcdb64256262b245d7337dfe1a1a67  gensio-3.0.6.tar.gz
 # Locally computed:
 sha256  8177f97513213526df2cf6184d8ff986c675afb514d4e68a404010521b880643  COPYING
 sha256  dc626520dcd53a22f727af3ee42c770e56c97a64fe3adb063799d8ab032fe551  COPYING.LIB
diff --git a/package/gensio/gensio.mk b/package/gensio/gensio.mk
index 40cb0df514..c6c5cabb9d 100644
--- a/package/gensio/gensio.mk
+++ b/package/gensio/gensio.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-GENSIO_VERSION = 3.0.4
+GENSIO_VERSION = 3.0.6
 GENSIO_SITE = http://downloads.sourceforge.net/project/ser2net/ser2net
 GENSIO_LICENSE = LGPL-2.1+ (library), GPL-2.0+ (tools)
 GENSIO_LICENSE_FILES = COPYING.LIB COPYING
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
