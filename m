Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 180C8606A31A
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 22:39:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=h4rZiHQx;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z2n90elx
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C750B40DDA;
	Thu, 10 Dec 2026 22:39:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id srxKuKtLe_j3; Thu, 10 Dec 2026 22:39:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 678FF40DBE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796942356;
	b=kVtdLoJyBWcbkjrQhlJ9MrKf64bvAoO1NVx1kKuKAtTV8gJbAnpxG3cs8tXepgFlNPvl
	 l1xEynCLIDWRrABVrER0tRVq79O8K5gvYke4EH9nuVwz6yeQVRzoM2FZ8tYQA4ZYyCIkz
	 +xoc3FiddO7CP1F/wwCW32satTzEKZNlVYjePwQhJTaMHPRnfDaaF9C8w3jzXAA50peKh
	 WZA97s05YloHiyxCGBVJjqrh6ApwYMuN92q8vekW0ycJstly+CBXMmK1UVObftUO04l4m
	 oJ6hH903Ggg8Z8X1H8aOaPzucItoY5OkE/+T4x0cJdZZYkuZ+LMfCW+HErhbfZ9ts2A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796942356;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=PTzPkqimkwXLR1z+3kw+TbY4y+o5fnWGNtpSRhVuYTA=;
	b=VaQtgslCddk3i1gDjkYVJb6lBjdDFqj9vxHLgekUGA/Cy+qRnY2S6Tcj5N5Q4+iPIX9y
	 BxM0Gn1AQ7sD8bmVwkc/FZFJVfMUQyZ/GdmaB8lstpwhn6aRUOUM8unl0dPL/PHd/GQMr
	 y8wlh3n8/06zkbrUxOPXDxQgiWF4BdYFthUppdPRFYss6HLwARWQFWXfNjxtAavHAPYmU
	 ghFXsewsGq9b4iq2oY1et38wLdBBalI3IDXZr5i/SNFikTjENjIHM3DykRj5cORffgmoe
	 rAjNVr6wciP8zdugXahuXCUFyq4fBulqn9mtC70+6w6bQh/50wCfOOyD9juFP5Jk1aw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z2n90elx;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796942356;
	bh=PTzPkqimkwXLR1z+3kw+TbY4y+o5fnWGNtpSRhVuYTA=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=h4rZiHQxEyJvRe/mIhAV008Z6Q44Vy6N0ZSvrg40x1FZx2f1ayJ7swd8K5giLLMUY
	 dG1dB7s7S3SV4s5MKE4qOq5gC9258jF6aLwS6oaq1Rol3h1kAeoVijST16V8LzIGSn
	 RibAjBrqA4f3uJzt9Qp3ikXuR8JrYg2oE4N7GxMK9FgPPn5K0lr3wNNkqcj8Kfou5H
	 NI2ZzUJ+rrlXJ96FkWBslKKLXMVdd1hWKAdHSlwOepEvOn+PckPT+T066trN0+8Qol
	 cT2NvGnXhE7PmT1eo6HbHkjgQwKxw2lsCVsSvv6Dp1t712BltX2nerMpEi83b4Z6Zj
	 udLQ94/nw+rLw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 678FF40DBE;
	Thu, 10 Dec 2026 22:39:16 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 5E95A778
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4E26540C7A
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id R3OWiQYw2mMR for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 22:39:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5D0C340D8D
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::330"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::330; helo=mail-ot1-x330.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=Z2n90elx
Received: from mail-ot1-x330.google.com (mail-ot1-x330.google.com
 [IPv6:2607:f8b0:4864:20::330])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5D0C340D8D
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:09 +0000 (UTC)
Received: by mail-ot1-x330.google.com with SMTP id
 46e09a7af769-8470d7d430fso197442a34.3
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:39:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796942348; x=1797547148; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=VoDOlavWOFK8m1HQiMv+CJcUOQDNF6eRUcylq3zebaU=;
 b=Z2n90elxdYD8k4FlK/uwZ7SCHgir2QUitHVQBvlpjtnIwYNuXvTS2cixVrGwLmgcya
 U6aArV3tFw9CGPNJG7+1i/mpUfouVLgJe8EvvOawcgucJ1OmlglsxnT2eh1dnRCbc/Bc
 Rom8tJtmgPGmY8Plkd5dC3Dtm9z1QO+GEKqfY42WiM/3xxlRj0+YtiCtQVhkd3D93F9k
 TjkvzUnUdShJ+QKcZ6l/+WuXZFcHl12+u0XuGg5QCBnNzvB8/bwFESuEHZ+KVgYa4jId
 z73DjKaEDMqZ0eJZaGOHs0iKcwDPpkS3mtsFjwzIcUTAFIncYL7c8sBzQZliv1ayp66N
 oQOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796942348; x=1797547148;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VoDOlavWOFK8m1HQiMv+CJcUOQDNF6eRUcylq3zebaU=;
 b=KvO7X3aZ+5XI9NnJkkCS+wDOto0jg9o4Zr9kYMH+V7U/rT02eKeMHGr10X+FcIO9nH
 uePgG80DwfKWd1KUwhcACxr5Y3Ks9gbGZE2iFOEwidVbIipzJ+DnuTgmyP/pNMvrHaL2
 80iL/sZQyC4/A9i3UXfD8lFq9w1BoUdnxbxSoe3S/iTtuxS7PRPe4GpWnu/ttwSPJJS/
 HzcAXrn4PTNIeNaaJgn2A5f8mMB3AU6hkftDGxKbG8WQcMXerUW5+/scByOPFsKv1Uj9
 prSH40aonmUa7AVVB/A00SE0ppXEaoyUwYT6g7m+fa0qdI3feSKzEaqh0ZFkKfIrqh3D
 Ly6A==
X-Gm-Message-State: APuU4Z/Vqs5tHIxt8/ft0JnNNmnsZFoy6ONRFFTJ6jwSY2i4HMBQgVpo
 NunDHIJDpnwHq9jSMN4NjtNfev9zUG2Ay85gKB+Ho4hRdgm1WCPrwZYl3prpFBisBfo=
X-Gm-Gg: AZFdTZfYybfMsorSieOKCcGVg4BKEjiQSYakHse6+soq7LxaoI5L14XTCRj2RoY9rBF
 ucg2iPE60ix8pkO6NZk2vb5u+YENm/OSt/mMIxvEQAuK5W/4aKQkhFwWthptcNHmdw8MN8ltDhS
 LnlTkmvqIqa1kX2v5QksYuE6HQWkJReGJLLwBhTR3gETVegxt2F9sG9ETQ/HuA68z1XogcNlrba
 BUejaqjrZHeJVptQihiQi7ZSxcIOoh3i8JU1ZsEfb0jAj0dS04c7emWR5eZk3Zlplf3BCOd0Hwh
 5lsfKeWKruJe6eek8CRCkS8gdgd2CicEeWtVvMviyuV5pFoaQomRKiOJtkXc33TcX891K+b9dox
 AbXDX1DExewvl9ByrkDIb1MCjGYj6ABnDnZtHzNJnsgP3XVIrmRraMT1KECAyymNZNm3DSfvU1B
 LJatPaKFjyXmkfuFZhzLGToEsRnhHh6Ymg/EFYodeqJYsJy/6xNJXsHXnoYy3+LK26IaP4/kfPN
 xKru4M4HVJvpyUiSIvZ7NnjBnzGWxVYp5hv8scqw7pSmjpFqGpTa1PMDURXMX60ixZcJH1mwo3w
 6q708JrD0ms/m+WEFyLaTC6zKcQgcB4LfN+9TE3NPb16Xnegh2glDNSycC9eKy+IJ/9DOqHAEot
 eNvbd+DXMWLjktakGdFl7C0jmsqwQlPrtQdrBi5G1bqDGLzvMvVjLZFWvkF3lMXrATQw6oBY7mL
 XYHdkHnWEriCNuF/5bRPFXIqjl6/YYprEA80S+gdRX8LZdUVgGjys4uWndN4We0446Z21Fhr3YW
 QD9PRra/INk0dheaNqpRIif
X-Received: by 2002:a05:6830:442c:b0:821:a094:b26d with SMTP id
 46e09a7af769-8645bf218bfmr1051995a34.13.1796942348270; 
 Thu, 10 Dec 2026 14:39:08 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8645db296basm216157a34.13.2026.12.10.14.39.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 14:39:07 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 15:37:32 -0700
Message-ID: <20261210223840.3536640-18-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-opentelemetry-api: bump to
 version 1.46.1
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
 .../python-opentelemetry-api/python-opentelemetry-api.hash    | 4 ++--
 package/python-opentelemetry-api/python-opentelemetry-api.mk  | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-opentelemetry-api/python-opentelemetry-api.hash b/package/python-opentelemetry-api/python-opentelemetry-api.hash
index 3db5a9fb79..8c54ff9ddd 100644
--- a/package/python-opentelemetry-api/python-opentelemetry-api.hash
+++ b/package/python-opentelemetry-api/python-opentelemetry-api.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/opentelemetry-api/json
-md5  ce7e35c4c1a5dd174e2f9efe0af1bae5  opentelemetry_api-1.45.2.tar.gz
-sha256  d7b0008e21e5fd61cbe7a7f34ca3b6905a78ab677d9bc395e299359c75cda6b4  opentelemetry_api-1.45.2.tar.gz
+md5  cef5d4f5b368aabc8f741a7d3f7d4716  opentelemetry_api-1.46.1.tar.gz
+sha256  070965952c8c5c5fe4784b19c1a413aaa9d4f9e0651bc3cbac4aa8a74888acd9  opentelemetry_api-1.46.1.tar.gz
 # Locally computed sha256 checksums
 sha256  c71d239df91726fc519c6eb72d318ec65820627232b2f796219e87dcf35d0ab4  LICENSE
diff --git a/package/python-opentelemetry-api/python-opentelemetry-api.mk b/package/python-opentelemetry-api/python-opentelemetry-api.mk
index 89a5c38554..9073d331c8 100644
--- a/package/python-opentelemetry-api/python-opentelemetry-api.mk
+++ b/package/python-opentelemetry-api/python-opentelemetry-api.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_OPENTELEMETRY_API_VERSION = 1.45.2
+PYTHON_OPENTELEMETRY_API_VERSION = 1.46.1
 PYTHON_OPENTELEMETRY_API_SOURCE = opentelemetry_api-$(PYTHON_OPENTELEMETRY_API_VERSION).tar.gz
-PYTHON_OPENTELEMETRY_API_SITE = https://files.pythonhosted.org/packages/19/14/cf3a6b6448849656e1e5f4e2101f3988dc6789724050096aba1bc5ccf592
+PYTHON_OPENTELEMETRY_API_SITE = https://files.pythonhosted.org/packages/7d/b0/99de1d44362c8cafb4ea383f28274fd5af2c06ca538983c912e1f9a6ec67
 PYTHON_OPENTELEMETRY_API_SETUP_TYPE = hatch
 PYTHON_OPENTELEMETRY_API_LICENSE = Apache-2.0
 PYTHON_OPENTELEMETRY_API_LICENSE_FILES = LICENSE
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
