Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1B7A606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 00:20:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=T0dOrs3p;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gCs48ky7
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8EF9280F6A;
	Tue,  1 Dec 2026 00:20:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TMB9PN3yhmDF; Tue,  1 Dec 2026 00:20:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BFEE780F6C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796084446;
	b=FcWYI9XJB5HT+Ev0+Zeb0QJ9hD4vhN+DsdAelZZjFVi+QcRy2Ma2otLt90B5Oe1RXmJT
	 MDmaClC2NywFiP2GMPcnutV4QXJmkE6p5MMW1bt7kTqUyjfNPN8GSmmAuwjxjPV/c+2ty
	 je9WprgaukTwM4R76V1rHHycK+VgWvBjTOSkqfz8QWhNxAWjD0X/W/hCjRPqMpJ5OHTAH
	 YG9v+j2G6sbgbf9hLMildAK8g3UKv3DziIlCmWwrYHJi0QJ8jMu1Vv1jw6YEEFv0H7LCM
	 op6RQ+k3YG2pCn6bWv59NG5aCTBp5Vd05k6mzqW47aPkZ7kiQ2qRv1XVBjdLuiis2Ew==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796084446;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=3M32nWvbWXjV6RF+B/W5hjOHW3qwV6abl2Nc1gNcztg=;
	b=ACZGtICdGGNu4U8WzlkwsvhqNJxRKD2w4Vr9IswyZQQFMWEtlFxm2gjEFG4yZDhwmKyQ
	 jzNGU++tvaTXUWbwUptohPmDKiJri4h8xug6ZVrI6ljbHfgtRwkRovGfoDaln4bAO/X+5
	 PTAmAZMz8okBjZemIkQ6x1WhShu5Ao1E6+3HROT3MbCXD4AhSCOe07P9bGJswCrYsgVSH
	 XBbbKNlymZ6eUaGVkhXbSelAeprxezqlq43TuVAQVzbcyZl/pWtiedLJH7YD2FCrfX6Hk
	 lOrQC/vEvP1iFVgHQBCOvTALArQGMqZLKEm8gyuZrWZxSlTJkULPaDDRj4kCAXsx2Sg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796084446;
	bh=3M32nWvbWXjV6RF+B/W5hjOHW3qwV6abl2Nc1gNcztg=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=T0dOrs3pOqdRfJ3audiDPfunRRmJnInYUnR6CaL5YXdRtGzLQVLJnDwNXWPB3g/wI
	 4MN7IPmkZ40aawFNAy0pN0CytDCQJzTv3M+M9vI2KOQEcQnQYqOYqGjZzoQFTuVvdk
	 Je6k1x6+B6DHncx4WtCheCJ/G4dRUqWjcK6Im1qk7YFzIr9CkvrDiKjwkFTRKcbZ46
	 +lF2SzItDHrZsVQR5lIoad0TvfsqoAGVjcWWSFQjK/l5ZTmkC37ToCnJoF12DkFCO1
	 roDe9xYPkl+zX2/QWnBO4Xv7Kld+L5OzUNhL1lhibbP9jhOTSS8KSsiM77hoDpZLpF
	 aqD44I1kSSK7w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BFEE780F6C;
	Tue,  1 Dec 2026 00:20:46 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 7C911D41
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 00:20:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7A13340779
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 00:20:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id f7eaptec8r18 for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 00:20:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 22F624073A
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c29"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c29; helo=mail-oo1-xc29.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=gCs48ky7
Received: from mail-oo1-xc29.google.com (mail-oo1-xc29.google.com
 [IPv6:2607:f8b0:4864:20::c29])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 22F624073A
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 00:20:42 +0000 (UTC)
Received: by mail-oo1-xc29.google.com with SMTP id
 006d021491bc7-71b47eede22so6463873eaf.2
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 16:20:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796084442; x=1796689242; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=+Ot7cro9rZgfVAkLDIa7osa+pxPkk1RKDVw6Ol0j7uA=;
 b=gCs48ky7D4x+9KEJO0JZwZD0RuIoho6R/+oZyqDltEFfJeFwKbH9FlCscXI0Bprps5
 o0VlqgBMJrOuwK9BgUCsfrMUSJYBwrDmn7YljhS+Ufiu8qyRHwc/+w7MyZarixwWam1F
 2OrnC00JMZflVia+cbKMJRU+tYdinwnYzPVkK0ekoLDlJQwkUYIjUB4qY9NOODr6xTxd
 4iwPjMWtaYeolnmCAXCb2A4DAA5ey7OhDy4dCc9VOxGEByYkva5VDtmpGcsOTCSe0QaJ
 I6YpFoc9080Mws0swOVN7jF7f+dpEGFM+Xj91uB2iTjZ57MIVNvQ4MA5zPvr9TIrWVOr
 YXQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796084442; x=1796689242;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+Ot7cro9rZgfVAkLDIa7osa+pxPkk1RKDVw6Ol0j7uA=;
 b=XMsHA9UWmPjrvrqJlVh0EPVIrM3fGACwFzvg9nKCjU7h22Jwr5CQ2WWA4uV8hCamke
 2MUBh54laN9UlPNTgieJ6hQ74FrWLnUUDfojEl4LP/F4Mr2s+FxWQH824jz6ywYnu7O9
 tj67iUVYsz31Uja8MFB2T8vcUtc7PXr2PgqtCG7d34thvei8tG1OOQwegYL9dedqFzIl
 aBnirNEKzWvNi6I+fV8czK4Qo99rjJB+u65ie9RNGb0fGFKlSynAhf78asFhgEdN2Fw+
 t2YaepxXOqssy726Nz159AKNyrS9vdd19edBfSMzvC1CX36YsIUTT1MA9RejWiCraPJ7
 ihMg==
X-Gm-Message-State: APuU4Z9JCaZVj3le2M5iyMLzmO6Q/I2Z03YJRz6bzbKakQJJ2j3z/G8z
 /5oKdmCqYZlylo8xkVNOKxujSIUlriZoExXUCP7//5jxY64HPhEsYZUK4gQzqMrj
X-Gm-Gg: AZFdTZep8BKeFwuFMcQbcW2euwm/pjTh7DIlUpZ42rTnNCjbXvbzkYG4zjnSMPE1ku5
 sk3JGUq9Fo448dj+yh9oB1ywyDzAqGlZF9M7s5lU0sp7H5B6B7aTXYSkSNydZeaCy39DtmuRBaR
 bNanuu01f3WWcDCT0UAfRznj7YTYVJcRvnxKclfnnzXr/NgfMNcUhGuogGxWuMGomYw1q7STPw9
 otlZ8I61cQ4Q5oiFxz4EpwUcB7d9BVifOXQKEs0odS3GI62VWfucej2gTXYX+KHJcLdzycM0YKC
 RC7W+/FhkjwFvOb1nASILoL+jvQkLp7mGK/aAfZmHCmCAyjNHuX/dOTy9F6XRog4w+1c8nGISSI
 b3HHD98DKwfhVN8YXAcbYIa+4WC/S++4Zp0qFwQLRZmRWoZ7/Cj0M+2Sw1gDbhtsNqlVBFYgHCB
 x1svbTckM7uFU3hQJLxuRwKYx2nRGdPyTM22Hye/h3QqSlZaw86D4f0V5xUkWKuVp5RbDd8kq/I
 kgdyZhSiHBsb89sETKqgtG4gRutnPEuPDxveFYFI1bO28ksaEgcdUurTF7jyQZCc8WyJ4r+EBtw
 4mZn7WL1Jos0BREI8gDrO70obZfBQQYy3p5NFM4FZcCN2CC6OC+W1oEcjhhlbYSwbj8PiLkwI5k
 jtho5YS+B+vp09ycpy2AWHxW1hPH8HydsWr2S/MzYhoErt/q6RSViplOeBIL5DbScsisL0vDoQG
 TyZ1r3ta7pJe8g21Ch7/Skc+vsX63auY4L0iQobsPCGv5Zzh5zkKfNItHMQHdYbQEjwF1G0s1vI
 bto
X-Received: by 2002:a05:6820:83cb:20b0:719:1ad8:a352 with SMTP id
 006d021491bc7-71b394030b2mr21097428eaf.27.1796084441908; 
 Mon, 30 Nov 2026 16:20:41 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71b38015c51sm23726743eaf.3.2026.11.30.16.20.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 16:20:41 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 17:20:05 -0700
Message-ID: <20261201002025.1461003-9-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-telnetlib3: security bump to
 version 5.0.3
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Limit memory consumption when processing compressed or deeply nested
data from untrusted clients.

https://github.com/jquast/telnetlib3/pull/152

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-telnetlib3/python-telnetlib3.hash | 4 ++--
 package/python-telnetlib3/python-telnetlib3.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-telnetlib3/python-telnetlib3.hash b/package/python-telnetlib3/python-telnetlib3.hash
index ea1afcf48f..cc38244731 100644
--- a/package/python-telnetlib3/python-telnetlib3.hash
+++ b/package/python-telnetlib3/python-telnetlib3.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/telnetlib3/json
-md5  ef45fdb8d87bad02153fff239ea3f6d0  telnetlib3-5.0.2.tar.gz
-sha256  30bee6ccbacc5c7540ae1a4fb990809eb81993d98900597c0795a5d1ad45e40f  telnetlib3-5.0.2.tar.gz
+md5  51645a94ff6c97a9389740641c40fc80  telnetlib3-5.0.3.tar.gz
+sha256  71c845a3cc339d462cd54e5926b16e5fb38b775febf2fb3ce1137b6bb30e92fa  telnetlib3-5.0.3.tar.gz
 # Locally computed sha256 checksums
 sha256  23bf24a5fe7cbfc70b962da94334649cf60a3b309834c72eb053d91d8caf60cb  LICENSE.txt
diff --git a/package/python-telnetlib3/python-telnetlib3.mk b/package/python-telnetlib3/python-telnetlib3.mk
index 8993920e2f..fa2f17e762 100644
--- a/package/python-telnetlib3/python-telnetlib3.mk
+++ b/package/python-telnetlib3/python-telnetlib3.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_TELNETLIB3_VERSION = 5.0.2
+PYTHON_TELNETLIB3_VERSION = 5.0.3
 PYTHON_TELNETLIB3_SOURCE = telnetlib3-$(PYTHON_TELNETLIB3_VERSION).tar.gz
-PYTHON_TELNETLIB3_SITE = https://files.pythonhosted.org/packages/5a/d8/f91aaffb489997de5cb04debb4e251d9523835737935dbed6d1fb2f20a9e
+PYTHON_TELNETLIB3_SITE = https://files.pythonhosted.org/packages/48/6f/b87a53d77072a9b2faa3f041e68d9266c49f3b965e3bf68db61d29ecbea7
 PYTHON_TELNETLIB3_SETUP_TYPE = hatch
 PYTHON_TELNETLIB3_LICENSE = ISC
 PYTHON_TELNETLIB3_LICENSE_FILES = LICENSE.txt
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
