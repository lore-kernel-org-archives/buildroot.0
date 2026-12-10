Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84C40606A32D
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 22:40:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=m1DFlRGS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RhGDL2aK
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 47313820FE;
	Thu, 10 Dec 2026 22:40:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id L7ZYpDomyBII; Thu, 10 Dec 2026 22:40:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 77AC2820D7
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796942403;
	b=aa2N6LVpY9RNSRn6v/JxClQPAfuVmzj5qKoIL/cIVzX3VIReUMx5z3S6b/h+F95raJcR
	 FQWgJut47k9bKeao10QeGhMkhr3JVAcEnUiH5siLTivjadgoPopD83JPanJ32B/D2ArxL
	 78jBpGMVmBufFOI03avJvkS3BPHGZ714G1CSBmujR62ffNfQBYLkYurLQDzrMHxUyqOjC
	 upGcgjTMF/EM027AOm7Rri15SlV3eZNNSVB2HeTIuxgR9hcp5hDiGdkjAlTUJSTmWIoIw
	 DcDH31MZoHoh5Sk8GAQg9m6bMsdbekkUaB9yQHvq65rqdFCNkA1jCr+oMhBrKlEUEOg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796942403;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=5izEy8OEmYUeZu6EXB3bj5U/NPUdGPjyeRaus6LbbQQ=;
	b=htuc4lOnCWgk5QNieIl6MaeTW/bKaBYz0ygPwDh+KhgYt9bq0OsvnNd9WITavorq8+Ie
	 rVsRptiqt7HdbMANnVhwlLhz6TnYAjKhwT0Bj5xPzTzaR/Dk6mTMqOfRHj6vJaYxhIPJc
	 e9w5MfPnqIB4OLRdofxm1/cP9naDxSgfnx7xcW9KPjEcka5Ybsan3Nc5KwcT4Ew77UJkj
	 VgGQw/BFmUvlQhiZ511SI9z2b+czfI249oRnLmk7BvwloxhZVs+YDXtQnS+irDHGXv7Yq
	 fjRGqnxohsSSl0VHQ/xyR/9Jd2wJbvATo59G1+8CqxNV2WSdlQ5IHeNIEyjZwdYWMnw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796942403;
	bh=5izEy8OEmYUeZu6EXB3bj5U/NPUdGPjyeRaus6LbbQQ=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=m1DFlRGSl1PNf71MdehJiKdo7JapeLGBws8qfUQODD57W7Us9L0/QUOvW3Elkn/ud
	 IJxncGC3Ua1j+HxGX1HvDKmI+jXpzoTg5eq3rDlpZhhoLq2Q8hZJxGd9shIx72tgxk
	 FW7r5EDb2p9U4nuVIP+jbbWn7xAhV5vBUnMmXdm9/h1TlMke6Vj8l5qwcsRiEqU3kx
	 K5IQW/toiKtQzwzwQXzLMh+1DYCp01KrcQBNJt4vC0aaIyk1FykIE6cK1h81T3mAhW
	 RaaMBZ83fEmhHEIf6Zgwx539bgqfCZwDHErJi6vYy0yMfOpf+Sl17CztFd3itADbIA
	 jDdrqsO13DFMA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 77AC2820D7;
	Thu, 10 Dec 2026 22:40:03 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 588B1D3
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 49C4540658
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LtGAbwSt0nf7 for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 22:39:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 61A3940149
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32c; helo=mail-ot1-x32c.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=RhGDL2aK
Received: from mail-ot1-x32c.google.com (mail-ot1-x32c.google.com
 [IPv6:2607:f8b0:4864:20::32c])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 61A3940149
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:49 +0000 (UTC)
Received: by mail-ot1-x32c.google.com with SMTP id
 46e09a7af769-862b98b2e47so186907a34.2
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:39:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796942389; x=1797547189; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=KeZg3wyCTErS9mfVzK0ix+7fbHyzn8a3BGio3tr2WMs=;
 b=RhGDL2aK9zq9sikLiQt6ow8YvUz90uznwHT74vQ0HaB4blcsokXtx1Bx6fMmxLasLR
 BGsRuJA7eIBo0TK4jQxaA6bqD6QSQQdWeS9gig/Wc4qg9Ptz/QhO3OvDFAqYX1uSiAiu
 OYU7jbWi8364v/WhhBRV+FWFa76t77xD5Uu5V5z3pRxvPG+YF/E776BlAs2QtRWXgWAc
 nhChwxe0ZNa1cOLcoyh4WaXvRIbjX7ir0ZHNgxkp8B9b9X9eYJvzzRdmN8Eiwwh5KUZG
 ouiZNDolUryYnE8L31hsT6iDYPdqyffxpcz89+lFTH4pTUS/rlNL3msqwR00nY3zqXrS
 5zCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796942389; x=1797547189;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KeZg3wyCTErS9mfVzK0ix+7fbHyzn8a3BGio3tr2WMs=;
 b=q+EYMEXTP9hRxDgIJ2nsSuUdv9opr7kcsYDLSHv5pgHoqrW5ZokflB59jGxO40EywF
 QWIh/d/ERBIBxO1mqD5zJzB9HPpRQ8gJhYANO0wvrRcbTQbWMbSA569+Y5oIRaN8gQIS
 a1tOV699RjZsFUfK448J/Q8HZ+Zs7ayciEGuDlvQMhsT46ouY8Q5IOk7jBq1Uzt0s5SP
 sRxH26PY13wYmV7hn2P1TAAqKdiGvqIHq6iGtxANW+zgJ8gqOObIRMuS1DtFtY5iMlQ6
 HSYjx/KUo+5oHj1H2qV+kKDYE4xnI5g/2IU0nfrnq1ZQrRMcrfC4qWWCj1tikwJ+gIET
 VF/w==
X-Gm-Message-State: APuU4Z/jTExZTt5r7uIsyRwk9i37sFUy70ZBgtdzIsRux7vfx/AkdCLv
 wari37WF3PHHn5oGBEWjs+u8cRoZy5j6ADltzOi108aBqzzq1PVyVVAex7eX5hjKJU8=
X-Gm-Gg: AZFdTZdvXrvWztvksQhmSDRuiVQsfURzHoEGSEuNnepC8iJ8fHOPdyd8gwELdQre+Wn
 9Li84qU/cFqYtEyONTkqP8EJL3zxKlfj6ok7ArAh6H9HrWxy/I/JwTqtiCgZ1mSnO/CZ4sN7/op
 TVEaBUkABzmJNmYlq6ZkEb1NZ+llZrcfmCz6Js9DhWko56iSuW2qhdpPJHxFEive/7R+35k+KBe
 sIeyw1KNtXKszRxK0AR9Xcu961Jk1I8e6V/FZttfeaYmAU8otvJKwQmBVk0YaaTLHT+DCHDKuVp
 s4X5Xr91raK/qf3N2V0V9y6nGo8qw4UYKzoT5RKbaqSbffov/vKtTShgNHQWPNU9oOx7ZloQQbs
 fSeF3KiXOXcrFrPbM/PW1uTTt2mkIXSem6HCk+aFKcLGvP0PwFwfOVfUBHO0a+UFycAzumgPHX+
 nJWGakhIWI0z7HbcFGsJydGMeRX+tdWB6okEK3Xi2wTCmfUjgysyiij2afGqFOb/0x5fO43EqXU
 OtqCHgqpBcn70JmMPFxi8ZJ+mAaad8MO8hRHjtx2h7At9fj7RaODFlNd51e9nQ1ernaOpA8C+n9
 ERbskcv+w19n6YHuzO+UBWPVP78U4CzcYI0DeSj0JAKOE7friKg9QSgp31BZaqbB5Z8Nlg4OzOC
 vWxa7hYcnuihHyLEPoQvX5BXxRJo2Hga44myru9EpPURA9s20opypaObFVyXCWGfgWQYmm+I5qL
 0f+r7hLtaUUckg5Y6Fg/MlSGTvLPZnAgGTxKFlLydH+Vf2OtnrHGO3Zuc4oAe3S7XUz5ifwNUar
 3VBU7hvjXMY8CItUstrsOpd
X-Received: by 2002:a05:6830:921:b0:862:ba3a:f057 with SMTP id
 46e09a7af769-8645bf96348mr1298927a34.5.1796942388895; 
 Thu, 10 Dec 2026 14:39:48 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8645db296basm216157a34.13.2026.12.10.14.39.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 14:39:48 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 15:37:58 -0700
Message-ID: <20261210223840.3536640-44-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-zeroconf: bump to version 0.154.1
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,TVD_SPACE_RATIO,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-zeroconf/python-zeroconf.hash | 4 ++--
 package/python-zeroconf/python-zeroconf.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-zeroconf/python-zeroconf.hash b/package/python-zeroconf/python-zeroconf.hash
index 55ce07406b..e9a90b1585 100644
--- a/package/python-zeroconf/python-zeroconf.hash
+++ b/package/python-zeroconf/python-zeroconf.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/zeroconf/json
-md5  b98c312465addbd8a25c23138a41b52c  zeroconf-0.154.0.tar.gz
-sha256  830315497af9bbd75924c2218cd3b64f0bde0e808ee316aabb5d9288836c0c43  zeroconf-0.154.0.tar.gz
+md5  9d4229087c37792983c0d42c800d078d  zeroconf-0.154.1.tar.gz
+sha256  2fca3578ef75cbb4d623b35679849b7dfbb2ed956910153039354d297e1910b9  zeroconf-0.154.1.tar.gz
 # Locally computed sha256 checksums
 sha256  73b9e1d4dc992630bbc22b4519f437020446bc8e913d0ad81a3292a79275a251  COPYING
diff --git a/package/python-zeroconf/python-zeroconf.mk b/package/python-zeroconf/python-zeroconf.mk
index e1280036e0..7b6c6a52fe 100644
--- a/package/python-zeroconf/python-zeroconf.mk
+++ b/package/python-zeroconf/python-zeroconf.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_ZEROCONF_VERSION = 0.154.0
+PYTHON_ZEROCONF_VERSION = 0.154.1
 PYTHON_ZEROCONF_SOURCE = zeroconf-$(PYTHON_ZEROCONF_VERSION).tar.gz
-PYTHON_ZEROCONF_SITE = https://files.pythonhosted.org/packages/d6/dd/b1eb6a87dc0376289fb78c13231c4702797da49dd0da062c5d46a4cff865
+PYTHON_ZEROCONF_SITE = https://files.pythonhosted.org/packages/66/84/bfbf32f777495ff9d96aff380570cd1b38e05f8787c0d6d4cc6a144c2033
 PYTHON_ZEROCONF_SETUP_TYPE = poetry
 PYTHON_ZEROCONF_LICENSE = LGPL-2.1+
 PYTHON_ZEROCONF_LICENSE_FILES = COPYING
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
