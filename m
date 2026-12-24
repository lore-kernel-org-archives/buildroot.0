Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 181AF606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 08:55:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=f1zE+WNg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Er7S+H4n
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A53F740D8F;
	Thu, 24 Dec 2026 08:55:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2jfI-jfaqFQz; Thu, 24 Dec 2026 08:55:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 769F840B1C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798102506;
	b=DBVgbMqH8YBCz7DrRZrmWBgHcV9GyzXer25JnQOpqEiRcTRUwg8m7YKMnrDXepsQZ+Ea
	 iISsq3ynC0gSHL0AmWfguSsaB2j63iHGtUgj1SqxJ2aAW+C/WY8F3G2g4LciGlDfDk4hP
	 378kE4Pp7JV6nKOITMOiupkLtqlKYWodXtZeQ8gP067UmCiGKutdgu2XUrRPcG7z/SQLD
	 P9ITDpxX4+efu6UKBwmq/WDSMrowtpsj6vFaQ0J9g7n90csSQyaxYiZYed/UsCXRElhRa
	 w25vOKG8aB6KFZYtLQ6RgsmPEntwmJe2ojru0xN3CLblqgWN+X2VUY3jrCvLY/EzVwA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798102506;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=RGVazoySYkWbMSnYE9Hfh1qf2bOvkejbFbRhXnBd4K8=;
	b=eEx5XSW25ShnjftBVl1fauw0qASNlnPWmJhZqeJ3t7pLpgO4Nqkw8VjGaclgieYimLHf
	 +DO9zIQggFEbk6y64NhelIOiD3wg2gQgyot9WDtuZAYDncOZuWI0FQG7MeZ47h/OG1u/o
	 xg7aInE8lquUE6zLs08gqQzrUF4/x37rGveD9mrBavwHAd8Q5SunDOVU5XpyJ3Xv0+S8e
	 SrrSk2eQSsbPmziYFo55Ruqj9v//BEK6ncH7GQbUY4GmujHagVHG6p/iuxqmbSRQD10GH
	 AqQ8ny9qSyjzSpqOiof4MW/ykbYuZtg5JqYWE/Re4QYVyCToq3tiBS2ElU7m80Gy1DA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Er7S+H4n;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798102506;
	bh=RGVazoySYkWbMSnYE9Hfh1qf2bOvkejbFbRhXnBd4K8=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=f1zE+WNgiMNl4VXNP8f6eX/TsUMUQoj9TXJe3/eDLUm91dzcDJf+brAGYJcVm6fQx
	 aeVejdVO5lX2/l3A2Ep/VEwv03TGB6lwe5cVEfGLqH7Oufxi10qsAJA9zuiz7P0rlN
	 nJXV71evMnsC3uJtgNFvK/5OarIVzIrHTEU5qHE4SjmK3ql9v2CHOpR/7VPN89WGz1
	 q2ZHFV+h4aodct4nqD2KJkUT47NHAcapU3d3Nl8+4zZfVbzoQkqkljhHscmab6y4Nt
	 aKKgbTTZBhfiKh9Cak+mKfJ1eeRPr7P/7SrTnuBWQSUKS37ROjXhgZg4XXZawIJq0E
	 l1+FvHI8Crtew==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 769F840B1C;
	Thu, 24 Dec 2026 08:55:06 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id F1643D35
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 08:55:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D40D140C3A
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 08:55:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2m6Zryjav9je for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 08:55:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 8E92E40B1C
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.116;
 helo=smtpcmd11116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=Er7S+H4n
Received: from smtpcmd11116.aruba.it (smtpcmd11116.aruba.it [62.149.156.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8E92E40B1C
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 08:54:59 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gebBxFvaz6VShgebBxmkAL; Thu, 24 Dec 2026 09:54:57 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798102497; bh=I4PLfRU0gS3S2xOsRs4TLoMbu/PN/gbgXrtxFEGt928=;
 h=From:To:Subject:Date:MIME-Version;
 b=Er7S+H4nv+C6E2iw2qvAkjaWT1ELmNpPAcNYm38YfgDD1gR3sH5ylhq3DZRJ96goQ
 Z0USpRFTNzgKHaetMIB5Lt0WUk9S0axm3i+OZ/CEsT3cMkEObn6aijCyqb4ifVTHrm
 kb0MLc3L3iNakxwpziFhu3wK4NmY/Qi1OkCDi4lA0uBYwdv6HAW5FqQ1PLxKJSu/i+
 Fvv61JO6QJdAt5GJ322/j7mWG2iLNINk62+L3qmd6BHkTratx86xIRezBBGCqWUyYM
 p6Jc6ohr0O6/8XR4463QXTQji4R6LkSSfHKJhQy20QpeyZ05lF6IppkrddPGMJMBm/
 8yDkMf5m7c90A==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 24 Dec 2026 09:54:51 +0100
Message-ID: <8c422067ed20147dd18b763d45a39a5599c03a7d.1798102464.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <150a6b627427b1d822dcb7084471ef5faa2216e5.1798102464.git.giulio.benetti@benettiengineering.com>
References: <150a6b627427b1d822dcb7084471ef5faa2216e5.1798102464.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfOTb03BtGrr3kyXTxhWfSxl09gUlHwpB7SQUtHhgA4gij9ANzS9p2AfmBXwi/5gbZyDpscvkzVOiLQAyR6D9adMKX+PNG2aCLscZRdWtXR49pez5rZmo
 dhk/1UpSiB2Vz7u4/1vg7uoRT5RxzNlT9LG4zCDshNRtn7h4LKZvR237e7FoU/B/vni7eQviJuddfAa3Kk8mZ143aDLEwxs8klw+Me18349WZ2YeCkMc9s4r
 jIz+1qIQFBCk3pIZiFClg5y6K6GVZl+UVi3xQgPi05Q=
Subject: [Buildroot] [PATCH 07/10] package/libucontext: fix build for
 POWER10 and later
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On POWER10 and POWER11 GCC generates PC-relative code by default. The
branch from swapcontext.S to the C helper __retfromsyscall assumes the
callee preserves the TOC pointer. The linker cannot insert a TOC restore
after this tail call and reports that the call lacks a nop.

Use -mno-pcrel for libucontext as we already do for musl.

Fixes:
https://autobuild.buildroot.org/results/d005ab87bf7db05ce073a4a7ec65287e26e22f69

Fixes: 3523e1ac79c1 ("arch/Config.in.powerpc: add Power10 CPU type")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/libucontext/libucontext.mk | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/package/libucontext/libucontext.mk b/package/libucontext/libucontext.mk
index 64ffa2ec37..90f89ab3fe 100644
--- a/package/libucontext/libucontext.mk
+++ b/package/libucontext/libucontext.mk
@@ -14,4 +14,10 @@ LIBUCONTEXT_CONF_OPTS = \
 	-Dfreestanding=false \
 	-Dexport_unprefixed=true
 
+# swapcontext.S branches to __retfromsyscall assuming a TOC-based
+# calling convention, just like the powerpc64 assembly in musl.
+ifeq ($(BR2_powerpc_power10)$(BR2_powerpc_power11),y)
+LIBUCONTEXT_CFLAGS = $(TARGET_CFLAGS) -mno-pcrel
+endif
+
 $(eval $(meson-package))
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
