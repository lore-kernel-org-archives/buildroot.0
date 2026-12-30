Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A85F5606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 21:57:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=LJUn2SSF
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 711F98085F;
	Wed, 30 Dec 2026 21:57:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zLt3f-a2o71N; Wed, 30 Dec 2026 21:57:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 8172C807AD
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798667846;
	b=sKYxVr5o50yArg/uAkvgZpKsMz/pMTw8KRFO53lGcf/Igck3tsTF1BRVApY0H8C6rHqO
	 YZrlHE8L56w93Cxzp3tdnR95uqJWArLnpWXqmrsWyJ3BNyyNhYtMdXtQLXyKvOPk2wACn
	 8xEITWF8N+NE4aL9xozFa0Pav6LLB9Pjk/a/mPIERIopCp79oM+0RPvT+94AfvzWwFNgu
	 y+8HCHqLXyIk2MhyiRDbKz4SkyRLn3WWIlefD9sgxoE6Ju8zoskUlUi1E6e0Lf/+CbYsV
	 3ssHYsDpgiQ2rS8MPIkptDm1q4VsUxBzSAkB4lS9sg6I4pWLhSzumnmHrRvyfWg39iw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798667846;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:X-Relaying-Domain:X-CFilter-Loop:Received:X-Received:
	 X-Received:Received:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-DetectorID-Processed:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=YCh463T1lJaA1SWjMfDFCrzag43KmzW3n6f0o72Zxko=;
	b=Dk/uhAAEAx69OzRhcslkxkHWIZUYTxBjIm++aY6Zzbl1G5eZMapgkbI8IXYYPhCpSSh5
	 PBJ79cldo9LWURAf+fmbHlkJs+On66nTn/rOuKC+5g8bie+vQB/LGz+9zrcK/NGPZPY0/
	 lWNfNPr3LPnzF8qvcOH2Pj1CvmDDqjH9yNiM5JquRAyba3iahcv2QGXC2XJmBur5wqZ+j
	 4VkK4O2e0P9xs7D5BY4Z0HE1x0Lwc5O4Gn78r3q2LSXNKCnX241OkevJM0+fhepx2VRZb
	 mY3+0LdAH0CPOC/eQSCG+/V9k5BXXU3APwOpm5s+lZWaPB/Gxv1dkNzS17NdkhMHUqw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798667846;
	bh=YCh463T1lJaA1SWjMfDFCrzag43KmzW3n6f0o72Zxko=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=LJUn2SSFVrABaK8ZiYZBUq1+NHgmsdmFLyU/b/pE8k9/HA05ROjaWrQF/P/kLh9i5
	 xxsJ4e3yWZfWuHE0zDFCmxFta5c3OvYbBsWsxPUOh9ld34DxKdl56CMPJnOFJyUmX7
	 uGX04ygi8Ln1qqPupjONzP3hWKWhpuZUtVVMk1Ki+eXr1POf8MnrtxFvR24GLEBZqc
	 1jBYybEOU1pN6y0lLjkd85NINxmN6LlTws4etLhkR+rdjOw4l6l7cd9fMxk8ar6l7l
	 /WsrBbTYWHzB348ZFPScjZ8HWv+u+jOuJBqZfidQNJOhshfG2kWv8HfJKQEB5lhNEW
	 5n/xYmKdbYYdg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8172C807AD;
	Wed, 30 Dec 2026 21:57:26 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id D4C3F1A6
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 21:57:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C615E60702
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 21:57:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iiCiXgfJvHXL for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 21:57:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 72DB6606BD
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::464; helo=mail-pf1-x464.google.com;
 envelope-from=florian.fainelli@broadcom.com; receiver=<UNKNOWN> 
Received: from mail-pf1-x464.google.com (mail-pf1-x464.google.com
 [IPv6:2607:f8b0:4864:20::464])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 72DB6606BD
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 21:57:22 +0000 (UTC)
Received: by mail-pf1-x464.google.com with SMTP id
 d2e1a72fcca58-8f22973cad1so3799074b3a.2
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 13:57:22 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798667842; x=1799272642;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=129HDOZOevUH2M/05w50rYk37yLkujoZbakZt1ny8TY=;
 b=GxWta81PB0UeKkV5EZNaQ5dN5FgMCw5jv4zhWKeFpEOQNpz9DUeTmdVms3FK6ZbEAD
 iFa57B5xca4gw1K1aTb29vzS7KK1kEE2A/mNquSVEz3C/ELedLaC+Rb+BJG4jjKvL9e9
 oxVq+X/P+mxSiTivuDFMqo2koQDGVWkUx8TlsNOBSOUE01N1QdzGVnz+y+bFx4BR5EpV
 pBbyndkI5IAQHSP47f5KMsqjhJsFBTN68ZzF/c2YW8RJbmrLnMhGEFDIzjgdGNv7dqF5
 0Ch/JZJWlQWy0UGJjkNn9guFzaGWnujYTt9OnflJR97P0ZZ85uDy/Te/X7VXVJm50QxC
 8DaA==
X-Gm-Message-State: AB4q+uFjzD0If1lfBwt/vnah343oaOXikS5vZpVA4fPTp42pCSj24hgu
 NwGTfk7xFq2nc4fnj6Fn2gf9dYI3HOLvHMSqCXnW870AwIfplToRt3A7lQK804rEghClp/iOic8
 cy+0xnFTjJ4MQks48XV8IrkaMZb3FaQAnSTaTnJh7twL5eZ9G7CJ6vrnNWtXU6PtGhbsIknQh00
 iUM6OcUX1+JbEkqfA0PSMUtl1EYsAQE8FnEhxPvLFQSf/FwIbKeQyWu2PvYaNShp9XXZBSXf+aN
 V+G19rSE1PagOEUAw==
X-Gm-Gg: AZFdTZeolWVHDsb+c9nbJMIktCV17QroBJqCYndFozsebM9k9WN3DDW3cquUA7p3vUn
 iF6ai6ZiJ2SaZMSMAktqAXtgYvC/OYh8zHzWclMcUTJu8XlaDxWBmyLQ+WP/6CFZ4yb2TI3Tqg3
 DUVw3qAH0JuIcb+ti8bl/gygEuIt4gcOG3vc0K/BHUawgC+bzW0gpfr/glAKI5C5Q02sA3nDvlg
 iH8G/phrIR9doP1jERDUOQXOs5oKpmQ7Ydwdx5N1PCinNHRAtIFPk7wlTcLDNH4gzaqYxu1C1xY
 KHHfzgSMYqQ39g7QF6IzhXwBagpHfYXaX7NqLMH9drVZhVVS8Ru9W9+0kSDdcW+nCK0jYD/xmp7
 xjf+O+U/NOkRkF6+6pqnbUvwdcc4CElDdgs5CbczAQPtUcau1G2vpu8KeI6WKLp1OBSPTQkix92
 0L4/palpELXzzhGZaEzjJuCHQjGPbfilF7/oy0Y6STlsTNnwvjDu0=
X-Received: by 2002:a05:6a00:f8b:b0:8ef:1d06:75d2 with SMTP id
 d2e1a72fcca58-8f274dfbae4mr20036116b3a.47.1798667841965; 
 Wed, 30 Dec 2026 13:57:21 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com
 (address-144-49-247-90.dlp.protect.broadcom.com. [144.49.247.90])
 by smtp-relay.gmail.com with ESMTPS id
 d2e1a72fcca58-8f246273ee2sm1101260b3a.7.2026.12.30.13.57.21
 for <buildroot@buildroot.org>
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Wed, 30 Dec 2026 13:57:21 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-389fc8cd3c2so11021207eec.1
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 13:57:20 -0800 (PST)
X-Received: by 2002:a05:701a:cbdd:20b0:1b7:7637:2511 with SMTP id
 a92af1059eb24-1c9b731b75cmr25747835c88.13.1798667840154; 
 Wed, 30 Dec 2026 13:57:20 -0800 (PST)
X-Received: by 2002:a05:701a:cbdd:20b0:1b7:7637:2511 with SMTP id
 a92af1059eb24-1c9b731b75cmr25747795c88.13.1798667839336; 
 Wed, 30 Dec 2026 13:57:19 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c153320c87sm106719195c88.0.2026.12.30.13.57.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 13:57:18 -0800 (PST)
To: buildroot@buildroot.org
Date: Wed, 30 Dec 2026 13:56:49 -0800
Message-ID: <20261230215713.2274237-2-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230215713.2274237-1-florian.fainelli@broadcom.com>
References: <20261230215713.2274237-1-florian.fainelli@broadcom.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Subject: [Buildroot] [PATCH v3 01/25] package/pkg-hare: really build the
 'all' target
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Florian Fainelli via buildroot <buildroot@buildroot.org>
Reply-To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Eric Le Bihan <eric.le.bihan.dev@free.fr>,
 Gary Bisson <bisson.gary@gmail.com>,
 =?UTF-8?q?J=C3=A9r=C3=B4me=20Pouiller?= <jezz@sysmic.org>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 Bernd Kuhls <bernd@kuhls.net>, Thomas Perale <thomas.perale@mind.be>,
 Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Refik Tuzakli <tuzakli.refik@gmail.com>,
 Francois Perrad <francois.perrad.86@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Arnout Vandecappelle <arnout@rnout.be>, Petr Vorel <petr.vorel@gmail.com>,
 Spenser Gilliland <spenser@gillilanding.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Pascal de Bruijn <p.debruijn@unilogic.nl>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Romain Naour <romain.naour@gmail.com>,
 Mahyar Koshkouei <mahyar.koshkouei@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the Makefile of the package has an 'all' target, the build commands
store its name in a shell variable, which is then passed to make as
$${target}. However, this is part of the inner-hare-package macro, which
is expanded twice: what ends up in <pkg>_BUILD_CMDS is ${target}, which
is thus expanded by make, not by the shell. It is always empty, so the
default target is built instead of 'all'.

Escape it once more, so that it is expanded by the shell.

The Hare packages we have are not affected: 'all' is the default target
of hare-ev and hare-xml, and hare-dbus doesn't have it.

Fixes: 69cb418bc802 ("package/pkg-hare: refactor build command")

Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
 package/pkg-hare.mk | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/package/pkg-hare.mk b/package/pkg-hare.mk
index 15dc769311a8..94705e21458c 100644
--- a/package/pkg-hare.mk
+++ b/package/pkg-hare.mk
@@ -51,7 +51,7 @@ define $(2)_BUILD_CMDS
 	if grep "^all:" $$($(2)_SRCDIR)Makefile > /dev/null; then \
 		target=all ; \
 	fi ; \
-	$(MAKE) -C $$($(2)_SRCDIR) HARE="$$(HARE_RUN_CMD)" HAREFLAGS="$$(HARE_ARCH_OPT) $$(HARE_LIBDIR_OPT)" $${target}
+	$(MAKE) -C $$($(2)_SRCDIR) HARE="$$(HARE_RUN_CMD)" HAREFLAGS="$$(HARE_ARCH_OPT) $$(HARE_LIBDIR_OPT)" $$$${target}
 endef
 endif
 
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
