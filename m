Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A914C606A31A
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 22:38:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=IKlpgX8P;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YLof9V9D
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8800481FC6;
	Thu, 10 Dec 2026 22:38:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XcXk_AOcmEOC; Thu, 10 Dec 2026 22:38:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 934D681FCC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796942332;
	b=d92Xw42MpF/WBW0RTy7gkPyJbWb/NY6wXFJUofNgNBttRiCb+uZhdtV/T4ete6pevX5v
	 otg4y4vRn2bPUxj3BhWZ4uRclBOYrovaQGSm9Ju9s0+WXjdI3A7YVlfOGc3ozLeUkFGej
	 m9FzmAsX6g8tQK3GpFpOaJYjfiyS4W/blO5Qui0ROASVOXre6eS63WrnnYglJAAVnk4Qi
	 CfOxcUM+G8nmtePVJUmjwBbJg3dTaf4e2tuwAxbY5VyarsrsYFC1wTH4q4F0mrdeI5ELt
	 tF7NbHcS+MtEf83jas4OSMsV9XxeQdeh6VOn7lfLRg8zy2Lqez8oJgQ70LjqxLyxGWA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796942332;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=aSWM3Fya3dk29q+ryeC/dKGImXhuSMR5nmc9qQPNcRI=;
	b=VSkF4M7X9TKA4VKrzWwBOHmCtYttCfwSD9cEAbPaNo/pIriUgAT5ChFMz+KL5LygWpkX
	 r0uKoi6kpb/pIaC8ao+JAp03rHFgf/XwRlEHubonqf5PzBtMCGZKBlev4raw8CT1EBWEa
	 j2dipLUv8UPA+bbC08RcSZqMqAWzXYyGWus1Ue4I+0r4W5k+18bWCqKitNAfzPMepFdub
	 RbCzG9NtsdlqmOKMFELGce01zkfXybFIptHgbDmYBR05JERZfO+qONdCHD3UZ2SB9gA5w
	 KlQDA2lcEDLjpWNvdYRBBx5C/lrhPWTLeBefmKpc6Jdm6HPn12ojKDxgHwjYWT8PqjA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796942332;
	bh=aSWM3Fya3dk29q+ryeC/dKGImXhuSMR5nmc9qQPNcRI=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=IKlpgX8P8frYVHbaimLZaMHtq/R16ofhK42NYvBE/fOGs1MagoZs8bwLjmtkiLAS5
	 mH9DSJoyhT6LTNqxS1qJMCqI32FMJvUJcqdtvWdPD/VMaFByCB35Q0w8jfeY65DImP
	 vFHNCwHY/E1mKDEIlWaKjkVCKrdTeih9s4nAng5bAO/KpOR2hp9tC79v4wadG6umyz
	 UeNb3SQyg4UncQ1l7yxYS3B8tRMa1OrzyzJQDfCFZQq+bT0HaAul1UoTAim+JzrPnL
	 bqj8PRZoOLIWLxkRPtzPFP9JBm0x97mtz8zPVrwZ1v3qp9VGhi8N52w3X4+Azij8P/
	 F8SsoLn2Qljdw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 934D681FCC;
	Thu, 10 Dec 2026 22:38:52 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id B73D3364
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:38:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A9DF340BD4
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:38:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QFYfoQIPisPp for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 22:38:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D498140BC4
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c30"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c30; helo=mail-oo1-xc30.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=YLof9V9D
Received: from mail-oo1-xc30.google.com (mail-oo1-xc30.google.com
 [IPv6:2607:f8b0:4864:20::c30])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D498140BC4
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:38:47 +0000 (UTC)
Received: by mail-oo1-xc30.google.com with SMTP id
 006d021491bc7-716c0217635so172489eaf.0
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:38:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796942326; x=1797547126; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Y+1FQP7Axr/7w7Lj9s5/NA6b8SLQADndDZqs5VsN4Jw=;
 b=YLof9V9DGbptifoiD36X/5HJXSjXtlZ+U/ghyIFqPF4bb9b9MC5DPjK2qoRccdJb0M
 Fu1RP3ebqD7PRwt0y+C/ibDgy3E54nOKiOtbXuaxCa+tqiTF6qBgu1gnrYsvB021HfZo
 wuV+/FYQH1leCLW+IcFHJxvQenq/jQ003cDgFJ20zwkLjlnmua12JwC2XHmprkaypSOk
 pQBJsdPOpU5JUxrye0ZkczlIbOMpXvE4SQQ0UGAIQ6dZywmTncH4DJL9GUAB5Rw7J+cg
 oVonpxEu7i+gpBKSBeiyNGDyjaWMIzFFeOlUFaqUJOAdtFxBZOyod9C998ReRZY3zsuf
 1/QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796942326; x=1797547126;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Y+1FQP7Axr/7w7Lj9s5/NA6b8SLQADndDZqs5VsN4Jw=;
 b=HZ/b6C1LxsYRjYfS41SsN+rAY6SkMQ9tiMGvh54twnIMPQ5YsVBn4xTJjkH4kyQvfL
 FLdSUR/+pXsRGFxBV99JqVPUqq8EOTqfhczNKcrUfGYMk12ZxJcQwm5i4q3XXe16GvzH
 PzyUErakhXUpcf7tX6NxiaArJcWvNCmVjEmiXvECFMpC4FWqLgsNYzbSJ1cI7XGTCCKu
 GQRirLu//Uv4LSNQmM3+5S2Z21ZQNfq09WrxM+1bV6UnHkcS+CiTk2zWK3ixPPPNxYsY
 Fz1IYFvlalpTk6P9Pe9OOrzx4q9heExd4Ivv1oHe3aVR+T+y+uZdmMzGiyboKr7UwL6i
 hJ+g==
X-Gm-Message-State: APuU4Z8EyRanJBk+Rj2u0jkiQr+aU/ZfSrquw2G633DeI4dhW6ddKVNX
 GX1suWiZZs73y3iI6mi7Ibktx8agiXQUJ4E5/jAt5xUUGeE8aG+BJDXnaiY6Cn6JQaY=
X-Gm-Gg: AZFdTZciBH2paXQv6hRNjNCZkCvdyvlSMZkAkc/YfM3jrdBsCquaFUrX1UYtFamtpjO
 66XsKS2Pm38KrvmPLz6sQqbKnddz9TUTsdb+PU+p2DVovJIAVWgWai5PQqI71+1BAKXVrsHNfu1
 Sc6+o56ln+qgQwOHOhT9qJRuVPZ2OB4ACwdYa0PoycYTjjSLctOeHOAEe42TlIwsuj2Oj7OFBYk
 dtR73oWq2seJwbGG2sQMkO4PSHVE8Xu9pOVoNG2eh0zSPFoePQt6pRCnv/FFbeG5JvKI0QBwVaD
 kA6BttpvYWEMshz0p5cbbgRJfNB5u1/FazL+zURSIY6Ntqw2DUWzuFAD9FJcWxAanxtkazmidaQ
 f20nQcLaHlArGhKXjvJXL6tK9LyEXMUw8TMgJF2bwTQzlLQ7SrK97Bk5uE8+K+UtEpOg9w4f3Jg
 A+rgELJEA/u8wqlTXdDv5YQyy7f3WmTfXhTOreAG+57vkveSUYfWj3fWef3A+po7UUvvC8u6asW
 BrIervrn8O97RsAk0sj9bsfaZt/5Gca6mT2v8UZMV8hNYNW6npHftZsLGL2kNRmRrTJb+GC+xQk
 JZvzFwmeYhz+VZ+2PcsArgZrr3b9atR+qHtUptBLYGKvPNsBdGODNDIPn70sUD+f3hXB8x8EkUd
 YyH1wJIt0swYxILzG7GsmIW5HIaWJp3MVq7CwZcFqqRh8dcr+dPcfrxA2nPOTE7CrlqrSXDoEuN
 mWEPY+ZXptk7dUnzsNJsJr1bR96YMFOgkEa6Nc7qdu+1taZY8GkKgcnNp7HfWVoc6fsrP9Gh9jl
 LlQhMsWsz2F7eqMSHocuVqC
X-Received: by 2002:a05:6820:1344:b0:71a:ee31:7b5b with SMTP id
 006d021491bc7-71c4c54deeemr568256eaf.3.1796942326648; 
 Thu, 10 Dec 2026 14:38:46 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8645db296basm216157a34.13.2026.12.10.14.38.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 14:38:46 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 15:37:18 -0700
Message-ID: <20261210223840.3536640-4-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-bitarray: bump to version 3.12.5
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	TVD_SPACE_RATIO,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-bitarray/python-bitarray.hash | 4 ++--
 package/python-bitarray/python-bitarray.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-bitarray/python-bitarray.hash b/package/python-bitarray/python-bitarray.hash
index 26dfec44ec..9d9ee0b03e 100644
--- a/package/python-bitarray/python-bitarray.hash
+++ b/package/python-bitarray/python-bitarray.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/bitarray/json
-md5  d717d25c2cf579a571f752c5754129f6  bitarray-3.12.4.tar.gz
-sha256  1f8bdf27eea32ab5783e32d3df105bab429e8097adc95d6307635238cfb5d366  bitarray-3.12.4.tar.gz
+md5  eab57f9a992f979d76c639281ab39398  bitarray-3.12.5.tar.gz
+sha256  b0383158d7cbbf5268b5a1eec299c86333e8b0bb0e71cc9be808a75702942f61  bitarray-3.12.5.tar.gz
 # Locally computed sha256 checksums
 sha256  e19b1180b6ee73307a8545716be9b36318cf4f926aaf3eb43f7fde3396a102dd  LICENSE
diff --git a/package/python-bitarray/python-bitarray.mk b/package/python-bitarray/python-bitarray.mk
index eab9f4805e..e99066d061 100644
--- a/package/python-bitarray/python-bitarray.mk
+++ b/package/python-bitarray/python-bitarray.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_BITARRAY_VERSION = 3.12.4
+PYTHON_BITARRAY_VERSION = 3.12.5
 PYTHON_BITARRAY_SOURCE = bitarray-$(PYTHON_BITARRAY_VERSION).tar.gz
-PYTHON_BITARRAY_SITE = https://files.pythonhosted.org/packages/2b/1f/7ba6857992322cca8f379a4858a864f1c05fd1c115e3b1b65000d28ce094
+PYTHON_BITARRAY_SITE = https://files.pythonhosted.org/packages/a2/c5/e1afced8641a0cf4ecc0052f9d82d4c38393762ea6f6ac5f11badd210da7
 PYTHON_BITARRAY_SETUP_TYPE = setuptools
 PYTHON_BITARRAY_LICENSE = Python-2.0
 PYTHON_BITARRAY_LICENSE_FILES = LICENSE
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
