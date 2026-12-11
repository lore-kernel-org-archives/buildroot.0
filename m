Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11DC4606A339
	for <buildroot@archiver.kernel.org>; Fri, 11 Dec 2026 17:11:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=aIZRx7Zx;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sqpqi6gd
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6A23140C1D;
	Fri, 11 Dec 2026 17:11:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5u53a8bKi2ly; Fri, 11 Dec 2026 17:11:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C0A8740BC4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797009096;
	b=bQ0KzJC/i/CSyMJnQGbqoPemCL9mZBgz9wO90A+RIURVO4/yI/jbn0eKFyRo5PKbQAYd
	 ujeKvRMaJLFa/YSZCGRyiYU+CyWAc/cwXu0n8vyuijT9hPWdSIqn5eNucaWgtYpnNCs26
	 TCH28ISgZef9+c/yniX8Z/xHPsjJj1MHlsLt+KIzlqVnTmFfVNIaXp0IsEOFHxvnWFJIQ
	 PE+f3O6L0QWmty1KkYDOiBe2EomW/MgF+XowAqidMjLwr96rRMeisF1XJXJl1BbEF/08I
	 frfhlAC4xXixRJpoAj1ZbA9VHhXbbiexr9BBnEsrBZ/F6UEYnvxh2CUYXDmYnDoqZUQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797009096;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=s23uqS/mIMeN3PLznvhouM30uWmo+3apjSfMaAGsEV4=;
	b=l4PWl7dwpG1IQQa/65OqtJem++8n6Zc85k1zwO9pXPBvUdIM7BRmqT7iwH1gIykcUs8C
	 0ker/V3jlBVJLx2Kfj/qrThZHtzfbs/BopX3XU0JialdyEqbMZ3zsOpxiJ/OfZhrh+PV6
	 9l6LPjYUiRm10qIMh1uCkQ2ukCpBkuDdtfLPPaiDdHF0LMk4HnK3opGvTxDK7FS23bM51
	 SWuJUDtVtD0dPw0Hhz3B9ih8gY572YMbUFrLrDy06KDfId+AvfskjUv68uDu73dJgtMA0
	 1wqYP33bf/eI4KOqDMXkcYD78fQ5PFeGYDKOa753xvpu8eF1rIP+inMWi5MgtRXarQw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797009096;
	bh=s23uqS/mIMeN3PLznvhouM30uWmo+3apjSfMaAGsEV4=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=aIZRx7Zx0KN6vNyVg40GsPBkYbpwHYQPcgxQUIPD50siOXh4DrODIcrrN+ypsoGyp
	 cTgRPl7C0BRcI54ik27YVpTv2PvFrihV1yBNMUjb6jk18UmR/78Nct3VvBPUYXdkZr
	 CLZF9G5VzyHK7kNIWCqb5x4nSIFqaPGlgljal2gLIACXwsP8prQdyCkMrw+XxcCZ7R
	 ZwRc42uJMhLBSYlZV2OSPEyUH4mbqDJGvqT5NqwiJWsLVjNlcM4fr3pABFnWC046h9
	 xaJqZIDhmABVyRLrXBOKPyTLSEHXV3a8azMX3u5usmzCRppbRCQ7eu4CmZfGVtWowD
	 +/VH0ECVUutjg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C0A8740BC4;
	Fri, 11 Dec 2026 17:11:36 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 912482FF
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 17:11:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8E810400F2
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 17:11:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VESCSR84Myhf for <buildroot@buildroot.org>;
 Fri, 11 Dec 2026 17:11:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 931B74007C
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::333"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::333; helo=mail-ot1-x333.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=sqpqi6gd
Received: from mail-ot1-x333.google.com (mail-ot1-x333.google.com
 [IPv6:2607:f8b0:4864:20::333])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 931B74007C
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 17:11:33 +0000 (UTC)
Received: by mail-ot1-x333.google.com with SMTP id
 46e09a7af769-864496f9cffso628281a34.0
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 09:11:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797009093; x=1797613893; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=bZs4xdt9+gsgcW/dOuELcb2wYylVk1WI/0qNLmFsoV0=;
 b=sqpqi6gdT2R/MijfZAhgvDnO93KIZXgulQIHMJhCjnYRBwREikt8nDdVh0K0Z23eRv
 1oo+E/9kl4pYhBS+Xm7Cpprwt3cNDrxHTR7AURt0FjpDxkpR6rP7ZjWSLWIY66UHidpS
 rLIFJ1ApksoeErCP98PEhkrCx0qRBq/UQwoFQki73eHXw9VXQekVpP4rQJR7IK1+jJ0w
 AGvIzGf9H8CeDJb8WtYYRcZnPktTBAyaKq+I9CnBH5rr+u3OPX+c+XklqzvL3aIsiXnp
 kp/TFuoaupi4G3CIhzkhQhcfQnxCpk3JXH6bQCRI9ASNdxskLf1GMXQ+CoWDki5jLWie
 IlRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797009093; x=1797613893;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bZs4xdt9+gsgcW/dOuELcb2wYylVk1WI/0qNLmFsoV0=;
 b=JiwMi1qpaW9z9E5zZGuo1k2g9bovVFvRWqFr4mJYUz0iaDFSzFM+CaOkR3YBjJvxMI
 XL0VOJdnLqi0V0QmgAfJDYMOeFcLsTT87ILvfnJwgD/dY+fl0SkX32fSXA+w4Cc79j+6
 e94unHavJ6YxmnYiFyNbl6gMWX1t6wO2hva+vtxXmYDglWsHVnFtbxP/bv0qb9Rp//xf
 GhBNmi9e0tj3kNVtM/VkikbwTpEh0kpTiTDh+ZMIpceIYHWguYzjrnkzgdUsaw13p3it
 Dc/jZPH0FUgRf8Rv4/NVkwNUwMojkp16OfdMH+s8vmXym9PyiJ21hFEsOYOaJQWos228
 l1aw==
X-Gm-Message-State: APuU4Z8gQF39Za8wORQ4kIxMSXZRluS0Y+t1ZvBNX0dVwbfm8jAHP7G6
 XPy2QFp8I1sUCEggMG7wIAsfBpD9f2BWraW2Zs1ylHimOoMQTr5X0xfQ0Lm1eQI5z2g=
X-Gm-Gg: AZFdTZcjTptREbe1sKM6mda6uRsBCi7bZI1RW6HNbvA6tufK1pG48WUNVjSoeRnOpHA
 ugok9RwZ1jBHK6vVK+sqk07qAT9mtQ9TMLMe+RAFQz6HtjX8cocCXkk9aYg6ZAq28TIbILT/Zj8
 uylURGvaDMpbWrl2t+sNK2yz3Ke7gsX+/rr9hn0IxJgbBfTHkxLdJ4i1dDgJ/PugNhOptvgQkMr
 wrMpPQtCQEyU/hLzsjDwDVkQXXkwMTgpLLpDgWixHzhwdzVCV6wZPEhjXzt2ekSgiqhO82D7SdT
 nKkmRaDO5PLMJobKEhgVdYuoKRS350uGUXUsndVkFJwnjTe1GdBE9ihD/uQjJnhwcbtvuxfwtha
 RJMeg2wKRuTmBbM6tf093Gm9pnl1RQ94OBZUQ1dIcgPeYrqV72wfQW2aa+JQkUlb3ITDBNgskFE
 UxDtLC/3IJ20mGD4JaqwLEhlx3dPEd7qbPvHRqCYbxqUZzZnBTT2AcySzDzrqxD0j12KucdbQmj
 INI2y1csCqxg2K4fcxx6m4AmWqZalGOmzi6Amb+SYXJxrCQ5eEf60Na9GSxtnuSEDM19E9d3P1r
 we4dJTjutfz8vj3U+FRLflQZs3DLgWSX8TtLKivlkpP+GZgEqQ3bfd0bno9Zkpvj+cI29mSaOIh
 fFxC1WtXVTqFcyolvZQ2xHhroHSt2OeM3hFOEIQoiqHw0K0uK2kIWQK85ioNlHpuHWUZ7+UpjxL
 zQPOmAe0t+KYiNYjHXnEOvzeEvCvcufuJWAN0iL505EBV2f5GvQStUNOudUpvbmbkoiPTa8D2Zq
 6cmKYiFoTGknj50oMABvMIUyg==
X-Received: by 2002:a05:6830:918:b0:862:b733:c7ae with SMTP id
 46e09a7af769-8645fea6d91mr1835214a34.29.1797009091908; 
 Fri, 11 Dec 2026 09:11:31 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-86460d5778fsm2042827a34.16.2026.12.11.09.11.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 09:11:31 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Fri, 11 Dec 2026 10:11:17 -0700
Message-ID: <20261211171130.3630445-1-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-ipython-pygments-lexers: bump to
 version 1.2.0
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 .../python-ipython-pygments-lexers.hash                       | 4 ++--
 .../python-ipython-pygments-lexers.mk                         | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-ipython-pygments-lexers/python-ipython-pygments-lexers.hash b/package/python-ipython-pygments-lexers/python-ipython-pygments-lexers.hash
index 90c69fa626..20758862ef 100644
--- a/package/python-ipython-pygments-lexers/python-ipython-pygments-lexers.hash
+++ b/package/python-ipython-pygments-lexers/python-ipython-pygments-lexers.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/ipython-pygments-lexers/json
-md5  a8d51d899ed01e1cb6773657cf88f734  ipython_pygments_lexers-1.1.1.tar.gz
-sha256  09c0138009e56b6854f9535736f4171d855c8c08a563a0dcd8022f78355c7e81  ipython_pygments_lexers-1.1.1.tar.gz
+md5  0aaf7a32034ead0e693c206397e93240  ipython_pygments_lexers-1.2.0.tar.gz
+sha256  d610f5400a7a0d81db15fb96b0a066d422b574b1f1af7c93910435b5f4a34d68  ipython_pygments_lexers-1.2.0.tar.gz
 # Locally computed sha256 checksums
 sha256  b1d0dbc0fa79774d34b8e2d0aec91d50d8caf05f7b40fc22c3010a4bd9ad2bf9  LICENSE
diff --git a/package/python-ipython-pygments-lexers/python-ipython-pygments-lexers.mk b/package/python-ipython-pygments-lexers/python-ipython-pygments-lexers.mk
index e86284b265..eba9d65c65 100644
--- a/package/python-ipython-pygments-lexers/python-ipython-pygments-lexers.mk
+++ b/package/python-ipython-pygments-lexers/python-ipython-pygments-lexers.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_IPYTHON_PYGMENTS_LEXERS_VERSION = 1.1.1
+PYTHON_IPYTHON_PYGMENTS_LEXERS_VERSION = 1.2.0
 PYTHON_IPYTHON_PYGMENTS_LEXERS_SOURCE = ipython_pygments_lexers-$(PYTHON_IPYTHON_PYGMENTS_LEXERS_VERSION).tar.gz
-PYTHON_IPYTHON_PYGMENTS_LEXERS_SITE = https://files.pythonhosted.org/packages/ef/4c/5dd1d8af08107f88c7f741ead7a40854b8ac24ddf9ae850afbcf698aa552
+PYTHON_IPYTHON_PYGMENTS_LEXERS_SITE = https://files.pythonhosted.org/packages/14/80/39a908d732c42694677cae5fa8d4023483f8b2fb4a0f62aec404a18be4fc
 PYTHON_IPYTHON_PYGMENTS_LEXERS_SETUP_TYPE = flit
 PYTHON_IPYTHON_PYGMENTS_LEXERS_LICENSE = BSD-3-Clause
 PYTHON_IPYTHON_PYGMENTS_LEXERS_LICENSE_FILES = LICENSE
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
