Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81552606A32F
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 22:39:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=pLGLavqo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AxH7ttgT
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5E62240C6E;
	Thu, 10 Dec 2026 22:39:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4MRAXZd4tT1z; Thu, 10 Dec 2026 22:39:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 932D640BC4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796942385;
	b=Ak4L9tnDvH0Iw7uwt/Mv8We52kPEEZOaJnzYm5oadD/RmCA6o9H9yLi+lwgSJ3ODcjjC
	 E0LgJrgDRNf+CgTJgCbu+Pd6UQaH6JMTIblI06fRksdjbONW6+NMVgr8PXUVbR4kfq1z+
	 9gpC8ulGTCG1ZNCbrfpAfZ+kShHlDOdW1maE8cwT76/1TMrfr/cJdhNRJfsOysFJnNifQ
	 no8jywuerwM/+aiN5+4KfhXWY1BynpT7PVysd21m5oBHXSS9fzqYYbiWt4POQZXotJStB
	 UGFxkclouWy9SrDKK3g3f3u6TlgEY7q4WRWRsOFgohxsd6Co/MG/Tg1KkVjbQ5DiLTQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796942385;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=ISzWrg/c0zqPsnKFP+FGABV8rErUZVgE/y3YJw9Y7QY=;
	b=Du3aU61ZG6eXU7HS/HMH/nukH0pmXqjz+q0PlCigXT0nY4TxJ4cnDwSu12fayBGcPR7L
	 /F7c6gFmtsA9p/zsBI7+7liilda6XzZ9gwvsGcN06iCjDVMjpcTu1g5g3YSntf6uwg5dp
	 Cp7laFKrCl6+7TZCXcfFHSxKkXisDZNVTCiVUnvFtjm4Kk03wOWpvaZ4DWQaIyY4TKbiG
	 m9gzfQZ8CINXAuaELIRryns/7Xqf1UatsEBseMxP1Xei0ALOaFscx5TIQZYURVkegjYX4
	 dOBKESphXi+HfmV5VGQm6H9hTwP1+LwwOU3o1PI8qO8vIC/fhO7P2H2eImMBUug1NZw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796942385;
	bh=ISzWrg/c0zqPsnKFP+FGABV8rErUZVgE/y3YJw9Y7QY=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=pLGLavqoe1xq/DJK8xtk6tX+YCfDOVeW3jmC4yHNU+9JI7oKR7+Rpm2PbmpkcP95A
	 A/NsK+IWwZRF5M6Wgj44YBJaTxx04dRfRH2hVQemLdYK+M0qn8rR1pwnoItKgS9z7m
	 TI1smmDfXcL2u0tFZFEEDmqQeOGBzI2h3foDoKjiKD0phz9I0csoSSh3CQJ9iMWlU0
	 5ZgSaVfDwwKLYee7NdT9BN4pjdDi5627qZRhzHn9Mu51fDgg1vwtCZeEO2J8bl3xiw
	 4yAk+vQSq/nmQjvt9PziaxUfY7e3m1Z3t0YuhEAlKKFTCZbN4lRw53RnBU2XUhH84w
	 O06qWVLdZ7ufg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 932D640BC4;
	Thu, 10 Dec 2026 22:39:45 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 7CC50D3
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 6F07B60B5E
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 442cpb0pV7uY for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 22:39:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 90B46607D4
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::332"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::332; helo=mail-ot1-x332.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=AxH7ttgT
Received: from mail-ot1-x332.google.com (mail-ot1-x332.google.com
 [IPv6:2607:f8b0:4864:20::332])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 90B46607D4
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:33 +0000 (UTC)
Received: by mail-ot1-x332.google.com with SMTP id
 46e09a7af769-845788309b4so182318a34.1
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:39:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796942373; x=1797547173; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=caLADCf6gD+0HYQBzC5AVotNLT+AZsXURgB5fNnmvH8=;
 b=AxH7ttgTB5wt/OecqgA14QzPRlE2xwLO1zR62RcrEXY7FG3IxbTSI6jaQDJ801JxCB
 LunkFk2T/NiUGsPktdSkzYw0uh7KFqhFWQHcezFXw93MsmMfepN1MTa1Mkz0/gX0Hthr
 W1J3QosiXJnY2anyeqUT5e1d5bc+tT9g5Rbc4IhUuEbOlQuW+UpHYseGgLkpmaZjKcuH
 AXhAkWcuACt30yhuxmWK7l35bUeQjiG2A9Il27oz86IHuPNSocynUR/vD6FffWxLA/5i
 uqYpuKYnCRkxTLMflInwv6Q+HStSlTpk8olBwd4j4c86X1PwXd001v4v6sl5wkAV68Ak
 /EyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796942373; x=1797547173;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=caLADCf6gD+0HYQBzC5AVotNLT+AZsXURgB5fNnmvH8=;
 b=fr2KYEmOszbFPyhRwiFfMItBf2//t8WnrKwRkebq6ilMhcsIDvbk2X5WO7z8As3fQu
 M++kvZ9JtJBQlsRynMzLOEgfzXIrLDGXVRvGyQ9XGzRJVecGU170LrrT5HMcN7iJLF4E
 /J5DRMkbYMRZJycatOHh5lFGArSMZazJ1tOfl2nuZmO9t3HXEYzdZoXi6DtECOo0I+og
 uGEfOOWjlbFY/dXHDQvTenSTxHX8XYpMRudvKzhrSWKzUXwc0UHPs4UpH6iz9j5pcd1m
 7jiSolj9cTsP4TAyusQIYDIc8qwsOAwhCfrkmdA/msmeJDl4vfTV1v61YqnAcr3MZy0b
 6Avw==
X-Gm-Message-State: APuU4Z8TR05uNLPx3x1dHrv/QPG3faiMEOXqfoded2FMlatVGVg4h71t
 6/zs0wpWVWQKSiMw5ekkGZs0xhi/liEDaACzcek+3sSHqANvQnp6eqz1uKYjWE/87Fw=
X-Gm-Gg: AZFdTZdIWHWH3pWLQqHyURq8nQaQpBsDCRZBa9Fazw9cc0RAm90KKRMobPnd2mCe7KU
 py7kMH8mEv5K8NZXqw41eZHlCSYjKRokJ+mc+0Tugu2eyfIPtrypAHVPk5dY7KLXsWtnmvgO5mu
 lWLSrvybHcyHARjkA7ng7S4+sCYdggsF2YqhkfC4eFVY5LbqiRFeT/KVai/VQocnZRWnBVAFpyK
 t2as5FbKI105kVI3QDrhI/5q1Ki8Mo9q0QL4SgrphujvFGM5KCDd9KPho4s2O5Au6FIoBvev5LT
 qnjuIsDQSn/G716YkUJRlDLmN+asrOdQynmUihbzryf03qCBbo4wf1lrxXmE5kgKYqsdGEPL8y1
 KzH0+ToiCDz7/5ZtM/zq1xM9PXtGL41Tz/QFqs5bZg3xdVWvULpdECjEqM7usrnM6BWBNWn5eiF
 vO0K4gXya6Moql7bOxU1j3o4oUDpF5/TV5EEMMQSdoEG4ey+7aw2sWP/3d3+CMvTTt4QcYQAtsM
 /dOUGrY9JmV0uF+tpoVZy63Ln/2on5lmjFrASxmwydRGBiCj/6Cxvn8CcNIys1rtmHX9yHsjBAM
 1oKv6c9izMEVjIQ129LDeCpXttt+lsyvMnNsqna6T2fyqEIsgcCYn2PIEG8f/M+5x4WRHxwvPEf
 ZxZ37qI7f/uNDQpbJXc/ViJZquiKwIH+zNUmRnIJ2JNKFS1NJNt3ixW5413ukz+cd6pd6oMjqum
 DgJ8FP9P0MkwI7Q94tIeaFUj3FXC1G3KgO3TNaJtJRfDmgexy4XPBHxCqoTluGIFYd07SMkoX86
 J+Lqh/U2jphRwoEXkpNqBN8
X-Received: by 2002:a05:6830:2643:b0:863:fba4:2e89 with SMTP id
 46e09a7af769-8645bf56153mr1125135a34.19.1796942373067; 
 Thu, 10 Dec 2026 14:39:33 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8645db296basm216157a34.13.2026.12.10.14.39.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 14:39:32 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 15:37:48 -0700
Message-ID: <20261210223840.3536640-34-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-sqlalchemy: bump to version
 2.1.10
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: =?UTF-8?q?Fl=C3=A1vio=20Tapaj=C3=B3s?= <flavio.tapajos@newtesc.com.br>,
 James Hilliard <james.hilliard1@gmail.com>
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
 package/python-sqlalchemy/python-sqlalchemy.hash | 4 ++--
 package/python-sqlalchemy/python-sqlalchemy.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-sqlalchemy/python-sqlalchemy.hash b/package/python-sqlalchemy/python-sqlalchemy.hash
index 0519ee7f74..15d0cfa69e 100644
--- a/package/python-sqlalchemy/python-sqlalchemy.hash
+++ b/package/python-sqlalchemy/python-sqlalchemy.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/sqlalchemy/json
-md5  0118714263e183cb2e6ac09e95614881  sqlalchemy-2.1.9.tar.gz
-sha256  d700a8b2edfb26282a470333d6bc4a454c4acda4d201a3bea7b72fa76c217d28  sqlalchemy-2.1.9.tar.gz
+md5  ad43e84e15e9a4af68dd325a9f0d6279  sqlalchemy-2.1.10.tar.gz
+sha256  fea5643722303be9cd9a9bb18924fb451046522d3a83d9b1dea118411575b182  sqlalchemy-2.1.10.tar.gz
 # Locally computed sha256 checksums
 sha256  e862bb5b904fb5513c3e14288d7a25a12eb0ecc7847a0a965d310e9a955e7cb9  LICENSE
diff --git a/package/python-sqlalchemy/python-sqlalchemy.mk b/package/python-sqlalchemy/python-sqlalchemy.mk
index 6903c93b8e..5163061430 100644
--- a/package/python-sqlalchemy/python-sqlalchemy.mk
+++ b/package/python-sqlalchemy/python-sqlalchemy.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_SQLALCHEMY_VERSION = 2.1.9
+PYTHON_SQLALCHEMY_VERSION = 2.1.10
 PYTHON_SQLALCHEMY_SOURCE = sqlalchemy-$(PYTHON_SQLALCHEMY_VERSION).tar.gz
-PYTHON_SQLALCHEMY_SITE = https://files.pythonhosted.org/packages/3f/69/b87a540f6888ebc1f63a6e6138e8dc0827331a9be7c5eb15e3bd40a76281
+PYTHON_SQLALCHEMY_SITE = https://files.pythonhosted.org/packages/a2/bb/5779a9a9a8557567a51728bcc402c14adbc5fff9d5fdfef4e47224a1d214
 PYTHON_SQLALCHEMY_SETUP_TYPE = setuptools
 PYTHON_SQLALCHEMY_LICENSE = MIT
 PYTHON_SQLALCHEMY_LICENSE_FILES = LICENSE
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
