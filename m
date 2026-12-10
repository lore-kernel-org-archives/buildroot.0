Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEC72606A32F
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 22:40:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=qRFnyAWz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nTXVAMRj
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id BBB5D40E96;
	Thu, 10 Dec 2026 22:40:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zfnf-lezkveW; Thu, 10 Dec 2026 22:40:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C81F940E63
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796942399;
	b=rGkMrdff1u+sVcOA17eUxpNRjzDWOvpwMLS1URQN3wQEeMUAPkyqY+O5Ojf6pwp76mQ0
	 dJ6mf1EUcNlz7OccyAihbOaeRoPSBKtxu4z5Hd01rlTWvi1jt8qW1u5hfJeNzXxAYXn8/
	 92smIGmvvKkpvjorZc+kfRji/3s13dJ3EwJhz2tmk1nO29xwk5QAEYOKxHdlKJvSwvdJu
	 LWs1jsl/bN1WZVMr9FGUDby/FmaaeNqwPVfS8lpYF7PgxN9CITnsz347UcY/sXTENvxS/
	 uqU8k5A7w+z5NHKDCJc9ylTNJD9n7KrS8lO+sPBYWL+Tio8RwSBvV1vyGIxDXC/kStA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796942399;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=inMgl+fvXuRO6NjBfibsUtz2R9bo4WCKGt4tmfeE+mI=;
	b=rIcFiyw/8F7qA8rGYqdQDbnE7GptDVzHmMjlds/e7cAhMMeuwpprhWwu6rFYy97HPFQu
	 WSXqluKX7wHw4NXnEY2v677WzkdwV9wgQsQS+Zn2a+Agqcs/Zm/W8bmHCS6ir2XRYgIwa
	 tNkNqH0xGX9CATMKCMU5ORUD7ZKXXqpK0QyxIDecMuMBabKEp9uMDRfu1l6xu9g16hjR6
	 9G6vf5FKCRO+64ssLOGPLXzrymEJWMGnEu8kXlLDU8LHOfqr/mGOdV3DTA66J9xd3rNgH
	 wv4Ne2CKJ8vOn5iQNqp6eks0oksgsTkup7DjNHIrJtBpJ7MzBnjsVeEU8exdKgmo0uA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796942399;
	bh=inMgl+fvXuRO6NjBfibsUtz2R9bo4WCKGt4tmfeE+mI=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=qRFnyAWzZchDnn/oJq6+l2F5i494WTD2nYiVHKuqvRzRlqe+WFehRDNKpgCK3DalC
	 wIQYPI2ZFASIPqmcpgjgchSljTwPxsazVMqepkS9Poi/JxIYpQuT5DiGi+dJlkQqqn
	 BKXvj75WxykaGCbFm4xNHn4T0ORxotbdaTLp7InB476ssqnRVULqbEi2XhbCN3kk7L
	 DiMmOIbQSz3AtffwbbsC926TTMH/jnkFHr0FEW/nwTF1eMvQPDcQ1l7SmrOGmEMuaI
	 f4iPeOWcLtllGSBmGWfLNZA1/6Wy+sQ752QJYeqYCS6jZl3jvfIX53jsII5Vrx96gQ
	 eFIIMwslhG5aw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C81F940E63;
	Thu, 10 Dec 2026 22:39:59 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 79A34D3
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6922E81FCC
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gLIyN_u6Qz1z for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 22:39:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9263381F9E
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::330"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::330; helo=mail-ot1-x330.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=nTXVAMRj
Received: from mail-ot1-x330.google.com (mail-ot1-x330.google.com
 [IPv6:2607:f8b0:4864:20::330])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9263381F9E
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:46 +0000 (UTC)
Received: by mail-ot1-x330.google.com with SMTP id
 46e09a7af769-86448194350so209671a34.0
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:39:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796942386; x=1797547186; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=rTYjSgnb6GN7EhrdGUoE4AsuweOTjR72qq458AWhcC4=;
 b=nTXVAMRjbUr0AxuT0T5nd4R0SZup1t3fjaRqRYaajzAhqOcSyIrOecn3eMGsDX41wN
 lyL7pQ9EsXMQrGTxnoy1bQo3CYxyRqOKJ1deFUHDpGHKlp/xLHzfE0wWn6y7FaNo2Dce
 /LztZnt6arCA8s0Tlmd+ncigFREuO1Nj0eVAKmwlq04lV+7lTblAy1r06MgfYPkIFi5z
 OMzDujdPrLSfIAqfX0bXhvrGHv+MjVYGNQyiRlf5FZGWOUhSjexXaYAo61wOc17R1ctr
 oIvU411KZCXd6Ia/cd/NsyWM8UZKc4D0KLQ7scKrBb0gtIZn2TgBLebGg5CoBSVUQZ2I
 2P+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796942386; x=1797547186;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rTYjSgnb6GN7EhrdGUoE4AsuweOTjR72qq458AWhcC4=;
 b=rVkXGiPyCjzmldEkZ+rkR9g7uZRkeT6RCVh9/RZrKh61zQnB0kU/rjNGn+xSwgTWv+
 L0JTQiZQebCWk09vkbcXZzTt6C8e3fBbrUM5XPr7pKIRZl2p9W9YmdCn5tPxxNJ18oBL
 4NwN9Ha6l8J7yxYZ3GwIv8tx5JpmeKdCYAoM89JvaMpj/QmLjqv29iQn8KfbF9Ir/2im
 ImfUDcIK+GSSX86mrhdgSAFgjZeX1GDNLoRHAd5FRidL6TXo70nBdMUMo8t3pTBrYYnp
 AEFFy6PBGR97x4N6JENj9ziOpnQu0Ef2j+/zTXveRCSNMhEowmgITOzN4Jgs9Ir7uw8p
 NWWw==
X-Gm-Message-State: APuU4Z/1kPHR1mU7o5lWS/OZF3s2cA1KXtrbHrCdFQ9v0S6C05LJt5wN
 wrVM1pOcx60IvaeZv0w85EQMXqSorQ4vACtmXwk6WnWqKauUHlJqs5HgNv4CzQCl7HM=
X-Gm-Gg: AZFdTZe4J0cD6sTxkOEbjPTTOvdhoFxGubpu72SuQRIu0RrCkWQT2vD1ETVVaCmehzW
 9OtqA81HhqZHBJjxiQK66/pq6QEb5qGhOqKW2wx/q5qFSxhZ2HNLBUcqK2skTpaXWsyIfLXXgCc
 KsYDNmkWYzfJlBLuf3ye/9aO0a0ygvgq0Lisz3IpP1oddKrXKxYHAk6WsEAejT/ANg5/J6s04Vn
 RPOsCVBsDgz+K99ja6pDFV9m3GaSfN96JRnzYok8pa9SP2x8LiTYwDAnPLikycXjSYBlMzjFUUe
 cSMTYp5FQuBduSlaYom3ceRidLGg1r+QqeiqD0sLhTcanqT4YM+K494iEMp/n23NYRJE1BHw7VX
 LJ7szKr7gspfSfcUjR7hJuXnl53FU8+46GB/x79uH2v7Q7fIgqXSZ0n8MsLPR0lqFYvHwvcsnqD
 QeRosBVIy9WYKcEBvpn5o93Gzk2gM54fK4wBOwuK4ERX2rBy0G0DsgPkvd6FhXG4Ih4rDpNqcum
 b+pFTS4KvF8V2RYsVA8bt8SoouOfYYXUlbHboIOFKHqJ3yzBNCbOFfsFZLN9J8zqHfBvZMOdbHa
 ZpI6Fan+MVGIA31mFuDOjRzXimjaExcCAUaKBQPsM2epSI6LBcrRTdhihKtxjnAwzpt3NbVGL40
 T4wyDiNIk80hZ7jDPKthPFJDd8r/+dZ89rkX+6yXhej6f82VGKsn6YYeFj5i70nIhYM6a+x78si
 m9NNJdx8NkyUmChXUmznGnZpdwiSPGOYgg+UJ66tMXFUSQbcB+GVsZAt8uqSNcWShR6qvMgSDi7
 /yszk6WSfgBdVOV2KaBq37h
X-Received: by 2002:a05:6830:438d:b0:863:5d50:714a with SMTP id
 46e09a7af769-8645bf03304mr1161034a34.13.1796942385699; 
 Thu, 10 Dec 2026 14:39:45 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8645db296basm216157a34.13.2026.12.10.14.39.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 14:39:45 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 15:37:56 -0700
Message-ID: <20261210223840.3536640-42-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-wcwidth: bump to version 0.9.6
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-wcwidth/python-wcwidth.hash | 4 ++--
 package/python-wcwidth/python-wcwidth.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-wcwidth/python-wcwidth.hash b/package/python-wcwidth/python-wcwidth.hash
index 4e59f034b7..bd3594b19b 100644
--- a/package/python-wcwidth/python-wcwidth.hash
+++ b/package/python-wcwidth/python-wcwidth.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/wcwidth/json
-md5  8b227a594c8e3415ec78724283c74bb8  wcwidth-0.9.5.tar.gz
-sha256  713534e2ecb16e0fc39f19e0a5dda997da76d010953e9e8f803e7971f8accd80  wcwidth-0.9.5.tar.gz
+md5  abae19fa088b1a7ee4888d688cdb58e2  wcwidth-0.9.6.tar.gz
+sha256  17ed780897b9dcc95eb71324425b2bc0500a6f4d4f2461db6ac4fd212daa3f3c  wcwidth-0.9.6.tar.gz
 # Locally computed sha256 checksums
 sha256  70b98a95a2144eb70af8017fa8c6d95ce247e40867436e8bc649e137fe13d21a  LICENSE
diff --git a/package/python-wcwidth/python-wcwidth.mk b/package/python-wcwidth/python-wcwidth.mk
index 08accfb2ad..7b86f10d20 100644
--- a/package/python-wcwidth/python-wcwidth.mk
+++ b/package/python-wcwidth/python-wcwidth.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_WCWIDTH_VERSION = 0.9.5
+PYTHON_WCWIDTH_VERSION = 0.9.6
 PYTHON_WCWIDTH_SOURCE = wcwidth-$(PYTHON_WCWIDTH_VERSION).tar.gz
-PYTHON_WCWIDTH_SITE = https://files.pythonhosted.org/packages/8e/da/d59374b2c893ae70a41fdb064637ccef218f25df8c67e5431a96708235d9
+PYTHON_WCWIDTH_SITE = https://files.pythonhosted.org/packages/26/a7/47de4acf6d05145685a9c8ac9de666af935a1cf491197e8add76d4c4f21d
 PYTHON_WCWIDTH_SETUP_TYPE = setuptools
 PYTHON_WCWIDTH_LICENSE = MIT
 PYTHON_WCWIDTH_LICENSE_FILES = LICENSE
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
