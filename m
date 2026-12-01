Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42AB2606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:59:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=MB+aqGUy;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xeeBhw3u
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 12DE880EBE;
	Tue,  1 Dec 2026 02:59:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NXmRUc-Q_5Vd; Tue,  1 Dec 2026 02:59:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4BE1780E1F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796093990;
	b=g6jwwZOvIOjM2aZtzjMPlRVF576wLJT4GkFo+PWdkhZh/vLAtNnq/ddnweTQr7hVpvra
	 z5lTsHRy0EZ8s+1rGvi2yhJhw1Glh5978wzd1+ApaEMiQrBYwivIeCg0mlSdGzxtmytz7
	 JLl+1tLXNpfkL7FErEYsn+aLJ/xlegQCzF7DRT4ceLusOpFpws+TSSFtoB0nvLs18TMUA
	 yYYe1LX5bbhW5+KbJyLfB5ss6B8TyrhajnXnZBM8qiUBDsESWiKFjNgblGlfLDlMSZQKh
	 N00Cuzze/HOnSL3i4ifrwz7Nr+rR2gt37Ql7OOD5ascTxMHg51N4ysxBDPJi2YrfeQA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796093990;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=gMkjgQ5fHKprROHzJRKMrzo+IXk0zSv9qWL4mfL8Q/4=;
	b=Lkvrmeb+qx4K2QDNiE2N5Nd3vWLzF/bpDVi+nEp4aBMFy9PtoIif0RBCjNyCdbZW6+W3
	 PPFT6H389rNFYh6A33nDdKSQeQhyNwDLg9xCWQPIvpDJkX6+QUQDp6Ik/EQyNsLM+sDe8
	 JkAfsCzgCTshSosP7T0uyOMolXJaN0Yx1CM8UgNViGv+lvSIzaUzacxXbidS1ugNW3vhS
	 gx+vEeCXjBh2YkJnlkmeqBi42xkvgGAU590exsPQNhicETa1EwE8b+FcJXUx2wUM3+LBH
	 eEZzp7lBg0kBdf0brTWqzZcQcrIzWvgzxdNnczrxsMYUxI2li4w9MW28rxZ33/Mgl0A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xeeBhw3u;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796093990;
	bh=gMkjgQ5fHKprROHzJRKMrzo+IXk0zSv9qWL4mfL8Q/4=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=MB+aqGUyZH9yO9ZTxu5ymyy15rqsMjFE7h/O5HeaLvfbue75+59cKfNDVwn6HsFPx
	 00EJXsqHQOVRlpQVsy18FlV89sI185Qr2ZXROZcM+md6ybphId8V0VG9SmkKlrYhLD
	 ryNGVRoLshzmMZIxYlL43WLYd5vzsh45fmKZsRWlQKM8EZWJubccB4tsYipz7Kp2PD
	 hZVIGEyzQPIYv/pldDMtrX8s510Pd+E7n4XKKOJHPpwgMvF+yIZatDF//8Oej8Q/Lw
	 3OPvP1vvbsjG1XT7/+OB+xUpFPYdlcq5JDLtP3OB+PrKZ6HMaeS7u65gQ2GulEe4Od
	 6KCtyWIgpgbOw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4BE1780E1F;
	Tue,  1 Dec 2026 02:59:50 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 5EB04325
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:59:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4719180E1F
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:59:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id v5Q1RYR2j7_X for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:59:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8D57080E1D
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::32"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::32; helo=mail-oa1-x32.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=xeeBhw3u
Received: from mail-oa1-x32.google.com (mail-oa1-x32.google.com
 [IPv6:2001:4860:4864:20::32])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8D57080E1D
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:59:48 +0000 (UTC)
Received: by mail-oa1-x32.google.com with SMTP id
 586e51a60fabf-4a76f0cce5fso5031675fac.2
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:59:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796093987; x=1796698787; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=uX901UH9foL7SR3lIE5A7pEngIbfUvBNvUy3Zc3hMDk=;
 b=xeeBhw3uu8FX7wEFPP+/HTmvCqDm3Y6yS1D+hUGYF5Nv0U5Ettb8YkkvFnHXNEJAwx
 UrCdYUH+kyKKggbySKwUWshthxOzFmBHZNBJF1XNMBdZBHkUm4FpTPkYSMhHII2XmMjj
 ZT1lVBXO6wGdYQDEN3h6Rn35EXlocgb3JkRvyN1wpG2/3WpbHu/HwC9HM/cZOuCUn8IJ
 9eZhJquRQxftFkppmSxLrT8VZuSEhSbGFNxSBwmETVgBDOjKSU+BVWqaHLhchmJfCVBa
 bxzEWFcMyuamzgbZvV5ZB2AX8vj8PMERgfRDoXJJXwevqbsWE7IcBrsmQNRnPSO60eNx
 sHTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796093987; x=1796698787;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=uX901UH9foL7SR3lIE5A7pEngIbfUvBNvUy3Zc3hMDk=;
 b=ksRQfg7M7R8bJqBVZO2DTEjfTeY7Rn5VNa/lU5AIR7XUzfZzHTG0Lz0U/Jcg3qeF19
 fZMBsQLkKtO08nxTQU0X02FWuVTPmMds4HVgm+awEkQsP23Uws5sgclYsVRMqwfoktLl
 J0dThjDmNtHoFlPv9Io2wWgJEIQJaLckzXQliKxI5qc2FpLx+EM6MsWjue/N5n+xRcq5
 ZmtYYGXI9RKTVj/lZR2yFyE11IzeaMUXUwPLwt28xkZGDYa0jul+Jan9jtprgZwGPLXN
 fq9d8MGTPIPNhxcpalMIQh7bubJd/RmRJuhQQEcCSzdTv2PCO8W6ElnC4WQTFed23ixh
 SXIg==
X-Gm-Message-State: APuU4Z9oFFATgE3xaQq0s8IP+wN1SWsBJwDh2SZuuPTNf3tm254BPyUM
 lCjX5cuWiKlQApsBOO3xdegYfLovEDT5rpaPUkiRUDi67v+HkTb90UQLkQvsWNK2ABU=
X-Gm-Gg: AZFdTZcAZQcY1SO0Ur9SEH2HXM9eiDe2QWrnV1JKCXG2fOmtOi3oY0bcaFZkwnvHw46
 GZZo7byXW4JI52y26m7M7ghMuVh0axAp/2cbVbno/0tSwC9JDAMSRlSOUNtxHSJKNyVxejYv6IC
 hcZ/KCb4LyR8dGGKS5BXwfoBRtGhyRgUadrNtFBvvn1xYrrPRM2uJ6Pa+mEqTJAnubIFyL82+n/
 G2hoHX2AK5PtSNFnNOQ/bKne1k510FUzb0td1Jei6q8KIqOltfmiz4QAbZUQ6e5GXsYsahOW2z7
 yhtHhTFr+P7JogBNaozvaG2kYvs+XqsYgOypYxuSox1ElQys1b+6+lFeEoqd71oYLQnP7NTRw0N
 1YHc08TWatnfbme0ZT/fcgD1Th/yeWOWQ2j34HlNvhWOkKNDuclkU+sxTspS0SvbD9RdGz85TzM
 h5TzTONZgIXaluCmaDIBmsuWgdY5lVrEOtxk/aH3avzI4ypjcZYnPT+XplV/sSez6wOD9nAx6Be
 oYNcO7rDzuFE5y5E/Dc+TyOKaTGn4SH7KsXOM6PBDwEwIreuv8/Uu8NoL33LNuKraHy3rl7Qxvg
 o/55DPq6xlLB8vkgOTgH6F4coJsjWoG1L6HMbZKx/U+O6YJZm6hsla2GGTOMfU9TgF4CWh3ufOs
 Sk2AFJo6z+ltdbf+3sohiw/t+IIcmO595Ir2mYh5M11vJwD6Cyf8b84EtFS44+6Wklq5FW5APAN
 Xm5+RT61MQgaOZkT9bgoQje+UPwNkNzNJdGWjIxR3BnW5J62Bib6824pyBuR4NVySh9rISiHG+m
 LpYZ6czU89MrEEsqxgj30zFwA==
X-Received: by 2002:a05:6870:21d3:b0:4a7:4ba7:21df with SMTP id
 586e51a60fabf-4bc7ce797f1mr35582831fac.5.1796093987255; 
 Mon, 30 Nov 2026 18:59:47 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bcf0794755sm29980429fac.10.2026.11.30.18.59.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:59:46 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 19:59:43 -0700
Message-ID: <20261201025943.1876620-1-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 1/1] package/python-beautifulsoup4: add missing
 typing-extensions dependency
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Beautiful Soup imports typing_extensions from bs4._typing at runtime.
Selecting python-beautifulsoup4 without another package that pulls in
typing-extensions leaves the installed module unimportable.

Fixes: ce223fb2e45e ("package/python-beautifulsoup4: bump version to 4.14.3")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-beautifulsoup4/Config.in | 1 +
 1 file changed, 1 insertion(+)

diff --git a/package/python-beautifulsoup4/Config.in b/package/python-beautifulsoup4/Config.in
index eb7d2ba673..2c3b882057 100644
--- a/package/python-beautifulsoup4/Config.in
+++ b/package/python-beautifulsoup4/Config.in
@@ -1,6 +1,7 @@
 config BR2_PACKAGE_PYTHON_BEAUTIFULSOUP4
 	bool "python-beautifulsoup4"
 	select BR2_PACKAGE_PYTHON_SOUPSIEVE # runtime
+	select BR2_PACKAGE_PYTHON_TYPING_EXTENSIONS # runtime
 	help
 	  Beautiful Soup is a Python library for pulling data out of
 	  HTML and XML files. It works with your favorite parser to
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
