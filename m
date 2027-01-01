Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C558606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 18:06:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ZsLe/hAw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ci7aSIaA
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 56933405D7;
	Fri,  1 Jan 2027 18:06:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hZMlrd8hnHks; Fri,  1 Jan 2027 18:06:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 5AE714074A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798826784;
	b=nv9QLFEALtqKOmZnCJRPFi5WydoJIKerDNyuWSjOJ2N0Sbj/BVbhifs8iHgQBjJCp60U
	 Dsb60flDy/njfuzZgvLZdmkyPJj18BjvvmJ/euf4EHTfe2ZJc1hXQ4tXDvM2KzhqQEMvn
	 fz61Ycq9COTbTmEKhlWHEKQfoVfCqYOjNgqOt8GPakh7IAxobDTTUEeq0xyD4g8r81NQy
	 he2ExsDNwZM1B1O6AUMnynQ3jncngbJs1cU4jw2fc9lUi3wUGuKEAumDMH5nHxn7hBPeS
	 lLK8/N3g04elVvOZ0cIFsS+rI2rwrg+5hHV1XeuaYr6kVyNHMbNWPPaddaaH1XBSv4w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798826784;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=O0R1TM5O28i0HiWaUDsWMw/ZA7e/7h/ZanWztnCSUVE=;
	b=czFTtUX6GZaXHg3OO5UgVXBODZxoZADOtI5Fb0b+uCf5W1ISo+0outraqI9HPntTygz5
	 1g1KVLuLVQqOumFdw4S374520eZghrsA1IqFgzSVPGksFuE7SGff44/xE9aFMpsSLM7U/
	 zHXC5wqJTzX2RA/7ZQo9xIGDzM/mgVYgRZrY3mnz4v0UMFs0YRjMGtJiiKhV+46WkiA2A
	 DJZo+cKrkmSywOMaGEf6DdSeOAdZZEbC8xdNTWJfU0EBTNZQX9CtnVhtHnFMlUbpnHN/j
	 AMX+VCj+LjwLAKwmReL3lJ392emQxzB5J/wLynaIuUjmsZj0HJxIPCy+GFBqfWerQOQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798826784;
	bh=O0R1TM5O28i0HiWaUDsWMw/ZA7e/7h/ZanWztnCSUVE=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=ZsLe/hAwaMdYMZZnytDYvKFYBzRRluvgDFdAlrgB+gk0QUMksmjc53ytx+g7uU5i8
	 St8z7qMdIs0CbG8rVd2g1WcTpV7XBtWh9Vg6s/ut9RHjOLw9wvC5kdrrhYkzVkqgAX
	 ezrnl3Df2bG/lrThvHrlBB/dmSt1rVBwUqjOpkRm6Sa9KQIHO38GZfn6fU+x+zb2HL
	 Ylid9dEa5xV7orVkgct3oPm5+ggOp9zXpNNPjb4A8yuJL6lanbE4auFFdkxjmmVKrG
	 DK394E966Ocxv+uTmfZxO/Y3zArrrt50pLyxje2roO/5iFKJJBTkXze1wN9ja8R+pH
	 Fu0RjHUBNqj3w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5AE714074A;
	Fri,  1 Jan 2027 18:06:24 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 14CB2D7
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:06:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id EED7E80C5D
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:06:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id D1VQjRmWYFsh for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 18:06:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org B23C180C0B
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42c; helo=mail-wr1-x42c.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=Ci7aSIaA
Received: from mail-wr1-x42c.google.com (mail-wr1-x42c.google.com
 [IPv6:2a00:1450:4864:20::42c])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B23C180C0B
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:06:15 +0000 (UTC)
Received: by mail-wr1-x42c.google.com with SMTP id
 ffacd0b85a97d-4ef78b685b8so7071043f8f.3
 for <buildroot@buildroot.org>; Fri, 01 Jan 2027 10:06:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798826773; x=1799431573; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DTItbhTPk9flFFBPq9eB7IDW3sv7BauYQaNHBUx2siI=;
 b=Ci7aSIaApHmvZouUEKyV5YkBoOmy9czmMiiPRFKD8jqy7CIkWYlufs/nEMXpmYmkZa
 1L7KhUjYusmwpkR23lUNqM+ka5viWhX3aYHP+U2HzsXojUl+K3OAWb9bomw1QU24wYNy
 qfOuG+nKVQ3HYrKBgWgU1mHso2Q+WALAvQ80YWSWgeHAezVYh4aWQLJuwESPC1J/pXpa
 IwBjZi4hY5Pqm391RKA9gz2bI0S1tC1sPs5MIMX7D74/gs2e/OCKycdKrfrv5Cf1c+Kl
 H32/ANCO6U2VwL9uvAAfd/gslpV/BJB8czigqdITVBjLXvmigGhhFgGbbW3jXzBtAEr1
 MIvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798826773; x=1799431573;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=DTItbhTPk9flFFBPq9eB7IDW3sv7BauYQaNHBUx2siI=;
 b=eudNO6nloPytjygeyydYuei81mA9kOQL7PkpBZFZQv82+pPSE5961DdH2fNBG386YD
 i0e2fJkoNUA23MaNzSKPNG8XaYQBkCswkzmPBTJkma0wD4KDNZC6xKQ8jz9ryM4lAftG
 6E7qfW3pZB3sF9iVR1aUm7MhzC0BZYMjdG5I1AeO77IYZaDKqptNNZcMoajViwARj7tO
 lGPVUEldMIKW6iM2t6tzDjrO6FAsp4bPJ4VdcokjCHWLY0vUCOIqIOHafAKyCs2Vy4ct
 Krxtm1U6LIhS7p70y6KxDQAvgX13hRkEy7151ZZXTX4eYJd0hcHQic+dVdC7oU5DJO5b
 8p3Q==
X-Gm-Message-State: AB4q+uFg9mlGjkYl0ctSObkkv8uJs2+sF5/TV3BXnqguyiCUZzWVnXmE
 JWhwWe3Y8qTk9re9pficENGs4omzrah80zoFadHUUc6lPuwh+MRWk1YoY1An9g==
X-Gm-Gg: AZFdTZclweHh7FslEsuzi6Ix16mFxX3l50s6hL8nWzNQLw569UbJ/IexTSaSq9YV5WZ
 AMRYTQKqx9kBRqmFIW1447Ex3o2PK3RpuUh0d5UMeZP0ovQD2cKntTmtG/54dDmbRz2gfx77yEv
 22NYIPS2nQ0IQPDZZHDufpLnzIJ+nmyJAAXtegZgC6KDVZRfrTe9NV4NwnJQtgePo1Bufdo9zjy
 dzxV2wmCSjuV8Ayjq6gjuZ1L+qH3GZwTr3wzR0CopxiK9kxeEFKKvpbaQwtfKYHBrGjldL2+Ezz
 lDxd8yw1zhrQPiy2kkDenYKRW47MxKsXPSJpa79GJyuuGE8LIPzqOeOtX7ZLMnyWt6DXPfRtCiD
 5iRaJL2SluzdKcTL2tKxnmX+UESautaU5ToUM5RBifqbpHFiklfjz6CWv45yQcUDHchCczacVpN
 KIEDSvZ9PRTt/EAaaaYmn94aLOL0t88mhy6YA3z12JyvrzQ8UKa4nsXk9SA4dTsERc4+wVxCqos
 lCk1Grk7JN/s0h4s1M4GAw1E0Qp/CEyFqzsxzNMQnwTNlvyKGZ1Cno2ceibI1h+k8VRSuYu6+SV
 /y3P81R+JR/IvjOno9MOGYEt4VzzTS8/GUZHWo5JCsPawW2uQ6xugu9YZuNu9DkYyjvWQBdj
X-Received: by 2002:adf:e014:0:20b0:4f1:70a6:59d9 with SMTP id
 ffacd0b85a97d-4f170a65b8cmr14565250f8f.16.1798826773328; 
 Fri, 01 Jan 2027 10:06:13 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f227c175f1sm815962f8f.7.2027.01.01.10.06.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 10:06:13 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Fri,  1 Jan 2027 19:06:01 +0100
Message-ID: <20270101180604.3981957-6-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270101180604.3981957-1-angelo.compagnucci@gmail.com>
References: <20270101180604.3981957-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 5/8] package/python-pluralize: new package
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>,
 Vincent Cruz <mooz@blockos.org>, James Hilliard <james.hilliard1@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Fiona Klute <fiona.klute@gmx.de>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Pluralize is an i18n and pluralization library, with support for
several plural forms. It is thread safe, for web applications.

The sdist and the git repository have no license file. The PyPI
classifier only says BSD, so the license is BSD with no license file.

py4web, added later in this series, needs it.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Depends on:
  - package/python-rocket3: new package, only for the context of
    DEVELOPERS
    https://patchwork.buildroot.org/project/buildroot/patch/20270101175848.3860286-2-angelo.compagnucci@gmail.com/

 DEVELOPERS                                     |  1 +
 package/Config.in                              |  1 +
 package/python-pluralize/Config.in             |  8 ++++++++
 package/python-pluralize/python-pluralize.hash |  3 +++
 package/python-pluralize/python-pluralize.mk   | 15 +++++++++++++++
 5 files changed, 28 insertions(+)
 create mode 100644 package/python-pluralize/Config.in
 create mode 100644 package/python-pluralize/python-pluralize.hash
 create mode 100644 package/python-pluralize/python-pluralize.mk

diff --git a/DEVELOPERS b/DEVELOPERS
index 18280ed2cc..cc592932ff 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -262,6 +262,7 @@ F:	package/python-matplotlib/
 F:	package/python-minimalmodbus/
 F:	package/python-ombott/
 F:	package/python-pillow/
+F:	package/python-pluralize/
 F:	package/python-pydal/
 F:	package/python-renoir/
 F:	package/python-rocket3/
diff --git a/package/Config.in b/package/Config.in
index cd33bd5b6a..698e14e513 100644
--- a/package/Config.in
+++ b/package/Config.in
@@ -1309,6 +1309,7 @@ menu "External python modules"
 	source "package/python-pip/Config.in"
 	source "package/python-platformdirs/Config.in"
 	source "package/python-pluggy/Config.in"
+	source "package/python-pluralize/Config.in"
 	source "package/python-ply/Config.in"
 	source "package/python-portalocker/Config.in"
 	source "package/python-portend/Config.in"
diff --git a/package/python-pluralize/Config.in b/package/python-pluralize/Config.in
new file mode 100644
index 0000000000..f3ad03eaf8
--- /dev/null
+++ b/package/python-pluralize/Config.in
@@ -0,0 +1,8 @@
+config BR2_PACKAGE_PYTHON_PLURALIZE
+	bool "python-pluralize"
+	help
+	  Pluralize is an i18n and pluralization library, with
+	  support for several plural forms. It is thread safe, for web
+	  applications.
+
+	  https://github.com/web2py/pluralize
diff --git a/package/python-pluralize/python-pluralize.hash b/package/python-pluralize/python-pluralize.hash
new file mode 100644
index 0000000000..56dd3a0806
--- /dev/null
+++ b/package/python-pluralize/python-pluralize.hash
@@ -0,0 +1,3 @@
+# md5, sha256 from https://pypi.org/pypi/pluralize/json
+md5  8d8a0a704d4fd593f135c74718b613a3  pluralize-20260519.2.tar.gz
+sha256  4dc83fa6a8b3f2e279499ba2aace43c98231e828d38f4a03fb221349e0708182  pluralize-20260519.2.tar.gz
diff --git a/package/python-pluralize/python-pluralize.mk b/package/python-pluralize/python-pluralize.mk
new file mode 100644
index 0000000000..3b63eb7d00
--- /dev/null
+++ b/package/python-pluralize/python-pluralize.mk
@@ -0,0 +1,15 @@
+################################################################################
+#
+# python-pluralize
+#
+################################################################################
+
+PYTHON_PLURALIZE_VERSION = 20260519.2
+PYTHON_PLURALIZE_SOURCE = pluralize-$(PYTHON_PLURALIZE_VERSION).tar.gz
+PYTHON_PLURALIZE_SITE = https://files.pythonhosted.org/packages/67/1a/00444cc68f6ed512f16ca51841d80c3c8b7fcc19b1ac3f43363eaf981c46
+PYTHON_PLURALIZE_SETUP_TYPE = setuptools
+# No license file in the sdist nor in the git repository: the
+# PyPI classifier only says BSD.
+PYTHON_PLURALIZE_LICENSE = BSD
+
+$(eval $(python-package))
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
