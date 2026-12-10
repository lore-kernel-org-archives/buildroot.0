Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61347606A31A
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 17:32:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Vaa1DF7N;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=lnZJe59G
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3D2C182048;
	Thu, 10 Dec 2026 17:32:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pubMDVuF5vT5; Thu, 10 Dec 2026 17:32:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 53F3A81FB8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796923937;
	b=Sp7mNq0RirpBRoCiIsYnBBlrwRveszJtovPhxadtRU2jTsaJaaSqJSna+uWI812XtCzg
	 m2zoJRvvF73UaAJc0K09j6buI6hurzOZcgf29kqopVt+ZS86HivpdfvWD3uQh2g4mW8tp
	 +dKXv0W09HVVkwVJdKz3lUpQJ3tw6wUtY9mWoHhCaPRCet58uMQ2afMfLHWvT+7/hIkSk
	 9XE3xW9YnStPqIdw3LvVpW7POnSCgFQT0Nvc2Q8W0BTIKBc/V9J64TjdxfAgqAdhRmqQi
	 RaAmRIXNADUYl0I2Z14GuxxtfQuyjQNWqYFCCq1nFqS89VxDyOs3p4YuxPwHH7pjrhw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796923937;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=YOl8dSQHg1jgix0JjbJsACFsyvIgUInSAOuiZwGOLDc=;
	b=eSdKHV/Tip20stSNpQBg7cClhGg7qIMqeVPo2S9Z4C1RJOvd/iI866HY4lUbFi5MsIkm
	 jFExWYRP/inW1h5FxsT5tKOJ0WX7pLJz8YxuukW8B4P2A/OOyJoDuADYtcC6QteMAuniz
	 7gwil2meuIdpThwRWtbs+jSCcoSZtJGce6D+ZkAeQcXmzBJ5wtbgF3T2QMTsjVVxwHVoi
	 uNb4SFnSE+4r4MTNGvBXhT5ckgUQt9vf5OTUTQ4Ky1R/8DOsXZlq9EPMygqwmYhllY0V9
	 cC8YaJWiNJh7kmROtbm7jGR6Rdfhne/QIatXJ7dHUH4Nebcb4AkcIjzB+GcSjfbgbuQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796923937;
	bh=YOl8dSQHg1jgix0JjbJsACFsyvIgUInSAOuiZwGOLDc=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Vaa1DF7Nt3D+7RvsH86DF1fDG/kdKErLOpcAVekgflKl7pW9e5MzFS6i1uemxH+AJ
	 Td+aSpDUB81KDpXEtHFTIAyf+MpSG7aYo691zxwLwQgt59fF1Ubdr92abXJxUuUyFy
	 xYketDrx+eigwO4rgLbjXYvQ/9aeDyY0EXMogDZImdvmRJTbQZGh9788+1BCCKAuzu
	 /UdyltasDtFz33OOgk5b6OifLvOI0fUdu/lZVp7MMr2qLg5BteGpdtVPqG7UOo7eZo
	 nSsaN0v7RiVMVMk3ZF0tf9jz1ZCspFsvLTm5PjZCpJDq4eX+ISVPriCq7O/JnVFF3y
	 C8vrwtfQJA73A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 53F3A81FB8;
	Thu, 10 Dec 2026 17:32:17 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id DB19C478
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 17:32:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C051B40C72
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 17:32:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mZFLPS_0jE2i for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 17:32:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6CEF440C6D
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.132
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.132;
 helo=smtpdh18-1.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=lnZJe59G
Received: from smtpdh18-1.aruba.it (smtpdh18-1.aruba.it [62.149.155.132])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 6CEF440C6D
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 17:32:12 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id bi01xCAa7FYYXbi01x5Lp3; Thu, 10 Dec 2026 18:32:09 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796923929; bh=T9xeWDOfmZ2DDyVrvbGfmGBX7cIjmKu9yUNY3PUK7s0=;
 h=From:To:Subject:Date:MIME-Version;
 b=lnZJe59GC3NQqFzNX7zjzHDUOel0on2Jrrhz9UybYcnKWPYUf0p1LAE6rjlTTnNX0
 HiYbc3qOWnSE7yRIq8stoU0aBLM07Y6eIYLcnbeEVT9rnLKbGdAeOq4udrUB8HBY0m
 CZDuJr1KhTeC2dej/XbVQ0u5r08bxkEm+HNLVobGG4aBPte4fp0RLIjCjmLlA3HCP9
 54JPJj4Iwppfq7Mlzv3Ixp6NBocynU8nNtL+uAU1VL2i90hl10jFh1Jaifs0puEFYe
 4OfbcLryhiGlqZ3K2QfBP3O5O9nL9zTkfzBvaZn2oWkuhI3DUhIawPfIp62T7kXeq7
 /f/rCyu6H+HIw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Vincent Jardin <vjardin@free.fr>
Cc: buildroot@buildroot.org,
	Vladimir Oltean <olteanv@gmail.com>
Date: Thu, 10 Dec 2026 18:32:09 +0100
Message-ID: <20261210173209.3982575-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20250429071410.66339-1-vjardin@free.fr>
References: <20250429071410.66339-1-vjardin@free.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfGJeomk/ly4aSblI2hfyocEWTt8TDBt2HAhAmhV3YOgjc3N1rTpKFk0/w30OhgrvRRkExjBOp4Ym6wc+kCEcZb51vIBEL2q4jpUAeK1VXXJxv6yjphOP
 NYUpgeATDXXO6ZNWUGt3t96Oo7d+5BNkjDIErv+fyzSEZPfh6OXgAF/Hnosnx2Gwx3N1z3irOmLpNxVKKX5we9THREDIujKOce5CVQlqcHICNMj/7b/gJBzQ
 uMyCO85ez1lWs7PgzikEeUsSIox8iEbX/2dYq97JI3Aljqr+S5qaKA+w0TDjbX3M
Subject: Re: [Buildroot] [PATCH] boot/arm-trusted-firmware:
 qoriq-ddr-phy-binary dependency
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Vincent,

On 29/04/25, Vincent Jardin wrote:
> The DDR firmware for the training is needed when the ATF is built.
> Let's fix this dependency. ATF will fail building without this path.

In TF-A (I checked v2.14), DDR_PHY_BIN_PATH is only used by
plat/nxp/soc-lx2160a/ddr_fip.mk, for the "fip_ddr" make target. The
default targets we build ("all", plus "fip" etc.) do not need it, and
qoriq-ddr-phy-binary already installs a prebuilt fip_ddr.bin to
BINARIES_DIR. So the build only fails when fip_ddr is added through
BR2_TARGET_ARM_TRUSTED_FIRMWARE_ADDITIONAL_TARGETS. Please make the
commit log say that, and show the error you get.

> +# This firmware is designed only for the lx2160a targets
> +ifeq ($(BR2_PACKAGE_QORIQ_DDR_PHY_BINARY),y)

Since the path is lx2160a-specific, it is passed to TF-A for any
platform when the package is enabled. That is harmless, but maybe say
so in the comment.

> Fix: 9fe5ac03c0bd (package/qoriq-ddr-phy-binary: new package)

The trailer should be:

  Fixes: 9fe5ac03c0bd ("package/qoriq-ddr-phy-binary: new package")

Is this related to your lx2160acex7 series [1]? If so, it would be
easier to review it as part of that series.

[1] https://patchwork.buildroot.org/project/buildroot/list/?q=lx2160acex7

Best regards,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
