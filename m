Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64D0E606A330
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 09:16:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=e6rBd9yT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=orange.com header.i=@orange.com header.a=rsa-sha256 header.s=orange002 header.b=AV1M73vj
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 24ECE80AA9;
	Tue, 29 Dec 2026 09:16:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id G5ZSVmiS4VxS; Tue, 29 Dec 2026 09:16:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org EC8FA80AD6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798535781;
	b=KcfQ7Sug6s6GXKfurabxtGFDuD9ifJ5EGl0PKLPdbgzglrmM9uW2prvzOuIqVG14wJtF
	 UrQ5+eVqhH5hTwJTkprhTnhKs9IOvdszXjpIs8tlsMK6SQPe9o13OUaPgT1i2KyMK5Eo8
	 foi0qSIY5YAm/NLCgiV1/GlEY38Yr8TWyZgGf+qGJAsJfLhHf7In7UewHJWJmG+Lh/y4V
	 Pu3TdjB8H7WDTDGNUpxpPgm+JLzbWZbo1NiAD5mK4h9E6HCQluo1lghWhppc/EzWpGmWu
	 5HA5P8PRKXqEsMbwqxEumoKUpPEWkQ/vfs8RLzwlWxjx9g9O8pF38/5+aAXgqUgXkcw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798535781;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:Received:Received:
	 Received:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 From:To:CC:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:X-Originating-IP:X-ClientProxiedBy:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=A9z/jlCca5n0xtseutxn5EYor4SiPmAzxp9QyehHji0=;
	b=l9aZ13gjC2l8uNtD67OVdYYNj4i8+lvHue0L25g9eghrzzQ1qh9vPLCVzJIyt5ibJVGY
	 ZTQohl8FSjH5cc2HNwuZh8Wu/dJkygQpaQ8Mfz4bSECTbBVes32EdfLqNvq1FAM11j+38
	 nuNwblHfUtOTpZkaiwY4W0yCKMoTW0cjegfhTMlLCgfhvXZsEopW7d/p1wLKgIdT1hc98
	 uJQtCMBntXMc+A9akgYaIosTAG7I6HPW5xxxGQSMCTQWZ+rznKJZtprvgbiRM2/ovKUa7
	 P99wykzU7VuQwXW+5gF0SX09Y12QH/bx9biqUnPq5T5f37ZnjvTT1DV2FQaZRxaGG9w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798535781;
	bh=A9z/jlCca5n0xtseutxn5EYor4SiPmAzxp9QyehHji0=;
	h=From:To:CC:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=e6rBd9yT0pHHkJ+/63ysGatWPxqC8KXAu819RTAq7LVS5u6D3n5uXGPHbu1YXbmdm
	 wkF53glMjyzHHGYRf/ir83PgKd3rABfDvcbjdv86KHSP8M+lejXxlls/r2FpLi++O2
	 R6xM1lCCofVnUl8nO0464XAnDuefCkm3ItqXsU7pdt7Ce/KHiInYlnecDAQFmeWtc7
	 +nniV6VVOvn8/1mPulNIdfJymIoqiQL5I75dabYgg5H7dw6pA8Ko3OsZMYne2m07d2
	 3xhGhw+ASlbvfT03vmmR8vAmAQtgo+z7ylmgznfYudA3kyzUs3kcPKMqTnZJUv7e9i
	 h43LJxZVnDRLw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id EC8FA80AD6;
	Tue, 29 Dec 2026 09:16:20 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id CC4BED3
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 09:16:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id BDB014008C
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 09:16:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id I4sMpu_IGrwQ for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 09:16:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 7684B40087
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=80.12.210.121
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=80.12.210.121;
 helo=smtp-out.orange.com; envelope-from=yann.morin@orange.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=orange.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=orange.com header.i=@orange.com
 header.a=rsa-sha256 header.s=orange002 header.b=AV1M73vj
Received: from smtp-out.orange.com (smtp-out.orange.com [80.12.210.121])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7684B40087
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 09:16:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=orange.com; i=@orange.com; q=dns/txt; s=orange002;
 t=1798535776; x=1830071776;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=YNqP9mWtp5Z0Aln1xoQDjt8fgLePe90JJ7Gq6pPbrgQ=;
 b=AV1M73vjhqmGh7TBnh6T/qT6YtbdIiC9bp4tgpwLwR8l7Ta1KLXzXlZ8
 uDS/56t/rI4EonYWFUnnlH7YZZr4FEdX2xsFgN0B34IwPHi0Jv3zwIfuQ
 NHquGSUsTlKyxszwFKi9Uws4JRuMNQNnq8AAyVyM0NpTX1AVauaPaOVyk
 9+kvoNvAzjCkS/tLiSWJsJgv7vg5nuxX9NpxPMaztUf2pHeBlQb/QykOY
 5wCWQdqt9wejbDe66L/hdTjud49yYB634vtPNtvu0bxU/8kL3VpEM89Oz
 mbprSByg7QLmddGAnVZ2vbbhOpgQXm7jyI5vImnvc6T/ICAgccFcgimpo w==;
X-CSE-ConnectionGUID: YDdaa4UnSmObsYMURcvM6A==
X-CSE-MsgGUID: yslyypeGTrieK88d+K9v2w==
Received: from unknown (HELO opfedv1rlp0a.nor.fr.ftgroup) ([x.x.x.x]) by
 smtp-out.orange.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384;
 29 Dec 2026 10:16:12 +0100
Received: from unknown (HELO OPE16NORMBX506.corporate.adroot.infra.ftgroup)
 ([x.x.x.x]) by opfedv1rlp0a.nor.fr.ftgroup with
 ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 10:16:13 +0100
Received: from yd-6wlzhs3 [x.x.x.x] by
 OPE16NORMBX506.corporate.adroot.infra.ftgroup
 [x.x.x.x] with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58;
 Tue, 29 Dec 2026 10:16:12 +0100
Received: by yd-6wlzhs3 (sSMTP sendmail emulation);
 Tue, 29 Dec 2026 10:16:11 +0100
X-CSE-ConnectionGUID: xWYWnq20R9atemNe0OP9XA==
X-CSE-MsgGUID: U4fds4LaRvCKk4TQ2hbc2w==
X-IronPort-AV: E=Sophos;i="6.29,133,1794870000"; d="scan'208";a="518909815"
From: <yann.morin@orange.com>
To: <buildroot@buildroot.org>
CC: <yann.morin@orange.com>
Date: Tue, 29 Dec 2026 10:16:09 +0100
Message-ID: <4f3aaf3c1c704816550f626bde1171a125b3b052.1798535763.git.yann.morin@orange.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1798535763.git.yann.morin@orange.com>
References: <cover.1798535763.git.yann.morin@orange.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ClientProxiedBy: OPE16NORMBX602.corporate.adroot.infra.ftgroup
 (10.115.26.30) To OPE16NORMBX506.corporate.adroot.infra.ftgroup
 (10.115.27.26)
Subject: [Buildroot] [PATCH 2/2] package/docker-credential-gcr: security
 bump to 2.2.4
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Yann E. MORIN" <yann.morin@orange.com>

Contains a fix to tighten access mode of the file with credentials.

Signed-off-by: Yann E. MORIN <yann.morin@orange.com>
---
 package/docker-credential-gcr/docker-credential-gcr.hash | 2 +-
 package/docker-credential-gcr/docker-credential-gcr.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/docker-credential-gcr/docker-credential-gcr.hash b/package/docker-credential-gcr/docker-credential-gcr.hash
index 27d0e0221e..b4393cfff5 100644
--- a/package/docker-credential-gcr/docker-credential-gcr.hash
+++ b/package/docker-credential-gcr/docker-credential-gcr.hash
@@ -1,3 +1,3 @@
 # Locally computed
-sha256  1d9245338465d02067573c9a83314ad5f32b3b0a74e3b984f00607e412e8b437  docker-credential-gcr-v2.2.2-git4-go2.tar.gz
+sha256  9321456cbeee2e6cf724f398bab69e33213665e2dbd3afc7ba1048ef71cb8d43  docker-credential-gcr-v2.2.4-git4-go2.tar.gz
 sha256  c71d239df91726fc519c6eb72d318ec65820627232b2f796219e87dcf35d0ab4  LICENSE
diff --git a/package/docker-credential-gcr/docker-credential-gcr.mk b/package/docker-credential-gcr/docker-credential-gcr.mk
index 1fa01a1e19..f2e5f7be3f 100644
--- a/package/docker-credential-gcr/docker-credential-gcr.mk
+++ b/package/docker-credential-gcr/docker-credential-gcr.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-DOCKER_CREDENTIAL_GCR_VERSION = v2.2.2
+DOCKER_CREDENTIAL_GCR_VERSION = v2.2.4
 DOCKER_CREDENTIAL_GCR_SITE = https://github.com/GoogleCloudPlatform/docker-credential-gcr
 DOCKER_CREDENTIAL_GCR_SITE_METHOD = git
 
-- 
2.43.0

____________________________________________________________________________________________________________
Ce message et ses pieces jointes peuvent contenir des informations confidentielles ou privilegiees et ne doivent donc
pas etre diffuses, exploites ou copies sans autorisation. Si vous avez recu ce message par erreur, veuillez le signaler
a l'expediteur et le detruire ainsi que les pieces jointes. Les messages electroniques etant susceptibles d'alteration,
Orange decline toute responsabilite si ce message a ete altere, deforme ou falsifie. Merci.

This message and its attachments may contain confidential or privileged information that may be protected by law;
they should not be distributed, used or copied without authorisation.
If you have received this email in error, please notify the sender and delete this message and its attachments.
As emails may be altered, Orange is not liable for messages that have been modified, changed or falsified.
Thank you.

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
