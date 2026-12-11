Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F17E606A31A
	for <buildroot@archiver.kernel.org>; Fri, 11 Dec 2026 17:11:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=WDsDmbb3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wVJbKNh7
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4DD1D60626;
	Fri, 11 Dec 2026 17:11:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gfITDbj4_I_7; Fri, 11 Dec 2026 17:11:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6018860AC9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797009100;
	b=S521UczEp4zrgHgdQbAZtg3vGn7citr8WTFOIwGC6SrDilukokoxxhCwii3WEQQexdDF
	 2/Dv10fNlrie9oTU8v7mR14HwjWM+gRnnt3x0fyPQ82DRUcsjdAaWQ7r3+ACyB4IEMllD
	 axgNpmWdQ+2MybcwROgxv7iuZCyldWdkrVJNHIXdfPz/pEbf9CpMAx6mMECpOS+rPIVuA
	 ljDQ3mGHv0P4XUf9ZjekZT5b8wbRLvYsg9h6vyiLhdU0xnwMnZ8PbdfA0Nz3kE1PH9mgn
	 feQYVqeooIK0c5gBHflVsgosNPN7bmRlNKQhKrbsibvewyk3gDCdsFbmBPqBmK10iVg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797009100;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=gfPqE3v5XiHViM7TtPsPE83ep13ZlbQYquUZiTf4YeQ=;
	b=TXByLSpuYtZKTdKtV2CdGPesb51X0W20H0khFbjvcO6V6fxnL+KtXXbXOkBlGDviMWxw
	 FDI5/hb4KjphNCYMSZAxmNPyb6JLpb+XZ2li0caTwYwMtiLmvQK3DeWPQEDa4yu7iRtEv
	 gS0qpXgnbMzwqFKi6BjRwCvlxyneX2rOgFS9zzEmkfDomnLIbv/TmMwh+QNL+cSwyGcD4
	 FcunjmhzQspMhG3d1xYfMJcVxBMIjatrczOmqDCb197kteCAH8wmMkZM5FhS/7QexIIvK
	 cwwT3rNQ6HHZJXLCJfv6hyY2vithWqMkns+talOb9/oPg4HQoYG8MSSIEilbQZdMRjA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797009100;
	bh=gfPqE3v5XiHViM7TtPsPE83ep13ZlbQYquUZiTf4YeQ=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=WDsDmbb3760fZgLkprk4iXldo8XXonKumhmzNVuhYOlgU8Z2lfUMvEkOOxwykWol+
	 hNApEz45XpzSb1y0MlwEvzqsWmbnfowx7GZysP3INCFLzyUugytI3aa2RokvzytNm0
	 +xsjxqfq4mYsbSBxGDdxmKEcUBJR54XBPOtomfSeztTTSEUD9DWwHZXyDGuAnQx88g
	 UItGxnnNzgKL3zp079JH36jLj1MYbCgVikpowRxHgE28Bhc7bcCYNhKWVM4GKI0vA/
	 REKCKwqYqcBLXg1PFcBffpOp+1nUWt8rBbc99eovyoCLNFBEBFUHUe8g2oj8+P4ofn
	 mGggHnvdyh+sQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6018860AC9;
	Fri, 11 Dec 2026 17:11:40 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id D2473364
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 17:11:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B86F7400F2
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 17:11:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bUA3iFgJicf6 for <buildroot@buildroot.org>;
 Fri, 11 Dec 2026 17:11:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org D059C4007C
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::330"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::330; helo=mail-ot1-x330.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=wVJbKNh7
Received: from mail-ot1-x330.google.com (mail-ot1-x330.google.com
 [IPv6:2607:f8b0:4864:20::330])
 by smtp2.osuosl.org (Postfix) with ESMTPS id D059C4007C
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 17:11:36 +0000 (UTC)
Received: by mail-ot1-x330.google.com with SMTP id
 46e09a7af769-8629fc8ad64so688099a34.1
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 09:11:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797009095; x=1797613895; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=xWc8xuz6r0ZwGABxRQSYHpF1RfaYnVtNXKAG325OHis=;
 b=wVJbKNh73Lqcatg5od2FYtRE6bO98fBSWeaJlpLI1VR4/8P5X4HHhRV8Y1mWbznB4P
 wzhZO1XNkIDXKE5IWRKLBU2RTWnyz3Q8kFfrkEw6K8DeabfS+hv1JGPQlJmdRFPRIwzY
 pxVQg16GnKJrkUFc9CvfAcrIa87W3hc0+I51TDDXQCRToycnPgkjzre76S/IUXYhVEqH
 o+kec3/QXq+TqbR1BdbCiLU0qlrQpFTUGxnxgtqYEK27IsyvrPrlCI7ehW93zORbLhd7
 LDrL7/3dTI8IyrAhdVuTqM/MKj37GomvchjIYe8UQYhedALC+Ft48wzOmTKX4720VIIl
 S4EA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797009095; x=1797613895;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xWc8xuz6r0ZwGABxRQSYHpF1RfaYnVtNXKAG325OHis=;
 b=S35E4DA+u6rrYgkVXbTCRHuXJEQi6tWC+hEYoksILvbXSwDEFRwSlSiyy9YmJDbpcj
 WDVLpGgQH7WBCtvygQ1Kzui5ELDjxbwWoxrKwvC7XzNmsH2piHhIzEhBPNIGC8EJrkqR
 cO/lvtIAv0FfZJ1+SzsZawv7B60rWF2qfed+cuOA86ZewnJgvNqHl2BBwSyogKEWPbmx
 xlZjVyOwHOcGKY7zmqPGqGwT9Hjiy4M6tXFKm1NbmLXo0L4calHAhsWI1/SbSlaW6zI8
 pnC2V32iwVEguxDw1ol0+M6MOV6iURA+Zt7U468IxiLj2LCRHD+4JtsPFvOzyZNvvO+H
 hBRw==
X-Gm-Message-State: APuU4Z8rObQQC8xgdxcFrqGCzFvby3iS6g+H1nuncFJSO+dMSKAD91hm
 7rtuHzfPPPz8J0Pm5dFUZhD5lha9WDf+eu9M2SLNENl7+JgYiTgKnAnPehITzLh8Lo4=
X-Gm-Gg: AZFdTZdSefsIhCw5YJCGdTKssrzK880zXXYRLsly7YD8o2BWMSvMb9ClGXGXMpHUI2+
 YMNXhWiBLMetAIRpLpz3dPqn9VBBSgYhA/xAyiyco+XyYXYo6m9kmh8f2NMeNdN1VvVCUiCu5t5
 fsSMTkjTefCL0VX/KWrctThYGedqsUGuUnUm+YxI2TBc5T/Il1BA7KwjoR0OXp6TNNbZmicUWGV
 cO/VoVbxh7FHtsZDj6BLmIElu0SQhsCgydwDH0QvWgJRI/gWGv7lj0m2AnEvFS+b6UYQPSKyIRt
 CrjM8uhley5ZJQNI1Cf0/yIdSy3wWC3UjT5gD0wN8HcSLuXVyLDMXezf02GZ99mtPON+7vtz9hQ
 oJmVj1BvzgJvqmD+mdPJeDNQK8aejG4OcWQDD6HZAANCcaEyOClItVrsIh5wS2cpr3Qh/hld1XM
 z7jWVcJHp6zQsARD1lwFuwjFpYjHafJaTHjEgH5M+w4XmI2jtADl+Vc5nVpoL54m5NypstctSgF
 DpLksiV3C0yMHg6c9FYicB9OxCgs7aZjhn/dn8bdCa7M0cFcgkYlUton1zYHcH/yOhFxOMAAoy+
 T9QbNQQ1MvDGs0qo//xcEASsHXYzSPHLmpXGDuB81nuiGTobso4DRi/dPu00rnxCMIQ+eKSoDe/
 EQwgjx7pCT/OogEN58zUcCWJUYGXdpu8Kk09HjUbqTPRR9s+JDKvKwUJhElbtLTWe9NSEeNvxJ0
 gOvMxwQv14tM/b7HhgU0rB0epMpV+9yvqbhEZf80J+E7Oz7Dwjx8NzzNkjFeCaUYlGrJVhieoZe
 Tn+YztO2FHEKOsTwzhlCYQs8g==
X-Received: by 2002:a05:6830:719e:b0:864:49c0:eaa7 with SMTP id
 46e09a7af769-8645bf7de4fmr3372463a34.30.1797009095083; 
 Fri, 11 Dec 2026 09:11:35 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-86460d5778fsm2042827a34.16.2026.12.11.09.11.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 09:11:34 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Fri, 11 Dec 2026 10:11:19 -0700
Message-ID: <20261211171130.3630445-3-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-opcua-asyncio: bump to version
 2.2.0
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

Drop the typing-extensions runtime dependency; asyncua now uses the
standard library typing module.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-opcua-asyncio/Config.in                 | 1 -
 package/python-opcua-asyncio/python-opcua-asyncio.hash | 4 ++--
 package/python-opcua-asyncio/python-opcua-asyncio.mk   | 4 ++--
 3 files changed, 4 insertions(+), 5 deletions(-)

diff --git a/package/python-opcua-asyncio/Config.in b/package/python-opcua-asyncio/Config.in
index e51d9c1aae..7ec00207a2 100644
--- a/package/python-opcua-asyncio/Config.in
+++ b/package/python-opcua-asyncio/Config.in
@@ -8,7 +8,6 @@ config BR2_PACKAGE_PYTHON_OPCUA_ASYNCIO
 	select BR2_PACKAGE_PYTHON_PYTZ # runtime
 	select BR2_PACKAGE_PYTHON_SORTEDCONTAINERS # runtime
 	select BR2_PACKAGE_PYTHON_PYOPENSSL # runtime
-	select BR2_PACKAGE_PYTHON_TYPING_EXTENSIONS # runtime
 	help
 	  opcua-asyncio is an asyncio-based asynchronous
 	  OPC UA client based on python-opcua, removing
diff --git a/package/python-opcua-asyncio/python-opcua-asyncio.hash b/package/python-opcua-asyncio/python-opcua-asyncio.hash
index 2911984494..4720a08aef 100644
--- a/package/python-opcua-asyncio/python-opcua-asyncio.hash
+++ b/package/python-opcua-asyncio/python-opcua-asyncio.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/asyncua/json
-md5  3bbc7886e7686ba4374ffe2e9560d95e  asyncua-2.1.0.tar.gz
-sha256  d741f5e21f189ac0a45b8dda13539c2d49d8d992b9b62d2758efe1bfd3d1454c  asyncua-2.1.0.tar.gz
+md5  46ddd3441828fd161816785d885862e2  asyncua-2.2.0.tar.gz
+sha256  44bd1843ce39cd7bcbcbdf00200560742139a3e411535a5a3cbbe326ea5c43b0  asyncua-2.2.0.tar.gz
 # Locally computed sha256 checksums
 sha256  da7eabb7bafdf7d3ae5e9f223aa5bdc1eece45ac569dc21b3b037520b4464768  COPYING
diff --git a/package/python-opcua-asyncio/python-opcua-asyncio.mk b/package/python-opcua-asyncio/python-opcua-asyncio.mk
index 4c81dd8d63..360962c9bf 100644
--- a/package/python-opcua-asyncio/python-opcua-asyncio.mk
+++ b/package/python-opcua-asyncio/python-opcua-asyncio.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_OPCUA_ASYNCIO_VERSION = 2.1.0
+PYTHON_OPCUA_ASYNCIO_VERSION = 2.2.0
 PYTHON_OPCUA_ASYNCIO_SOURCE = asyncua-$(PYTHON_OPCUA_ASYNCIO_VERSION).tar.gz
-PYTHON_OPCUA_ASYNCIO_SITE = https://files.pythonhosted.org/packages/c6/90/13c47fa62aa83f2ed98a931aa3a7bcc77a3e7163400eb9f2d9e1d3c9df07
+PYTHON_OPCUA_ASYNCIO_SITE = https://files.pythonhosted.org/packages/1e/53/cc3a5f62988da737a592e2a89f6666d43cacb67f90afd80eea410619d5c2
 PYTHON_OPCUA_ASYNCIO_SETUP_TYPE = hatch
 PYTHON_OPCUA_ASYNCIO_LICENSE = LGPL-3.0+
 PYTHON_OPCUA_ASYNCIO_LICENSE_FILES = COPYING
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
