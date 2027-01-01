Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CD22606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 14:19:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=gGQLjoTT
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id EFF00608C7;
	Fri,  1 Jan 2027 14:19:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QFXYXd2GBKK3; Fri,  1 Jan 2027 14:19:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org CA934606A7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798813164;
	b=OB4DqRcz31Gv0ARSHB5WYGubB/uQSwCJnOIhyzCFhx5cLC9PWm4ycdvcqkM+tdIh9oIl
	 7sGeInpBjshmfXs8TfqxZO85OJGPDm9MCCxNdLS+RFSzzsUk1e/dEI8nZJonPpwxzDJNy
	 N2kJ0vDWsCiV0wuwtQ6uT7yoEZtAgtg3Epw5MN+JtZZzVQNIqB7Y9WA6a7dQxQ01tjQHA
	 1f2qvQk06Xx3tnh6vjPz50zE/1r3ndxezIQoOYIKvpKmEHI8giNqvRm6a42QkU//Ybvb7
	 DqcQ7BOsGTDIAVXCXXVdK9+TjZ1mFUVPis7dvR32SXZPtGcJj2ZQTnfY/M0pjAEsbHA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798813164;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=q7c/sRqL3nD10Hcf+W4Ix34+n8bsTbeS+6dqPOknM7g=;
	b=HF+75PXMoxITrmTfU4wo+Cl092yatmr3FmgmN57XcHmuRU5KVUbbpBz4dUFubjbqBLMz
	 B8+6q7cE54Skoatxu7w6hZ167dukg8USncZID6xqt7W1SZNhxCI2it80e/w8msr87PY1P
	 7/sg1PO1pM558wcoaKHBWQU6VoylQPYZMbMXa03vxrOMHxNIqG1LfKEX3XOmuOgA0J/7S
	 1tym5vPMNXWWXSktVLgHPkSa1fHlgClbzuK8U9laEPPnFn9+bRvUqBT05k78dHJvZiqK5
	 3uPYakFStcPsXxpme+byFje4Z+gCUEJGVBgXBTPqpIL5ThgGnoYlbVOQ+bbUGEYapiw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798813164;
	bh=q7c/sRqL3nD10Hcf+W4Ix34+n8bsTbeS+6dqPOknM7g=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=gGQLjoTT9mby9YQ+QYqZdtX5JPI4wWb6f1e0rjRTeAy6PS3V4Fb0iG6fDG/CztB5G
	 UHhxMWxNdi3I96WDhK4rz5Um10gzMQVXG/YScW1HYPLkhexlJJcesicEuQvKiip3o1
	 HehQV+qEzIm9GoA3AiTksXEA2FJAL3A1VN3O1Gvpdi2JTLw1ql5F+TrLvec6yMhNd+
	 Zgu6Lxyk0aif885BFBux1E01RVMCAR5tiv3+Ige3sZewHGk6qFGBsIXGQDImWMle1g
	 etJvE/jEzlxdoEPtRda6zDmnje/3rNPKLrj6opJk6QPWYFGcPBbad6c+DyWupY36HL
	 Ja+jBPRe7LCIw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id CA934606A7;
	Fri,  1 Jan 2027 14:19:24 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 610ABD7
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 14:19:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 52F8E606A7
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 14:19:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aFf2OP3npmPu for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 14:19:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 485636068A
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::14;
 helo=smtp5-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp5-g21.free.fr (smtp5-g21.free.fr [IPv6:2a01:e0c:1:1599::14])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 485636068A
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 14:19:21 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.2])
 (Authenticated sender: ju.o@free.fr)
 by smtp5-g21.free.fr (Postfix) with ESMTPA id 5B82960128;
 Fri,  1 Jan 2027 15:19:17 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Fri, 01 Jan 2027 15:19:17 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 15:19:17 +0100
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: buildroot@buildroot.org, Joseph Kogut <joseph.kogut@gmail.com>
In-Reply-To: <20261231133852.168594-1-thomas.petazzoni@bootlin.com>
References: <20261231133852.168594-1-thomas.petazzoni@bootlin.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <3f6b5d1f46e79fdd9b0150a566bcca43@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/at-spi2-core: explicitly use
 dbus-daemon as default bus
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Julien Olivain via buildroot <buildroot@buildroot.org>
Reply-To: Julien Olivain <ju.o@free.fr>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 31/12/2026 14:38, Thomas Petazzoni via buildroot wrote:
> Since at-spi2-core 2.59.0, the default_bus Meson option defaults to
> dbus-broker instead of dbus-daemon, and if /usr/bin/dbus-broker-launch
> is installed system-wide, the Meson logic thinks we want to use
> dbus-broker, except that dbus-broker support in at-spi2-core requires
> systemd, causing this failure:
> 
>   bus/meson.build:85:4: ERROR: Problem encountered: Systemd is required 
> for dbus-broker, but use_systemd is set to false.
> 
> Explicitly set -Ddefault_bus=dbus-daemon, since our current packaging
> of at-spi2-core only support using classic dbus. The package can
> always be improved later on to also support dbus-broker if needed.
> 
> Fixes: 
> https://autobuild.buildroot.org/results/5a90b18da0cfeefaf37217b70d91ed96792801cf/
> Fixes: 7d69f163032481cbf5c2a99dcbba050b215d69c0 ("package/at-spi2-core: 
> bump to version 2.62.1")
> Signed-off-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
