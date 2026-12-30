Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 710FE606A6A1
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 10:24:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=O5W2GsZH
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4B18B4051A;
	Wed, 30 Dec 2026 10:24:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id E_DOLw9EkYk1; Wed, 30 Dec 2026 10:24:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 80F6A40525
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798626243;
	b=czMdYV2ne+67ZyZe6ST/ROkBTjouJ02mlSrofb80jAvizyTpMq9Dmmi0JQiRmrVbY+9R
	 KtWINE5SlFBnRgRPsocLzZ7BDDqpbcJ4ZziJJra0eiOpT0HtdQSgO2chnpGup1G+sbdgh
	 D/xmi+UKep7GT3D4PzrB28Oc69tggPtf0otYgGMttQl+pZVtoH8wbaqvsPD4IgKBd87Ec
	 3QrzRy8uGlKwhtMViCSj/ZmIMWdy8eEKIX7VzNcatpqaiPLfBN9oXInEFROhFRtkYtslW
	 dNBBKNS3ed9mZLx0AXmVc7oaQKkNPKWiG/tdBw9+FiUeAOpqTFDAblDQhjUp3gNNTSA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798626243;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=kFZqMHfU0Mr0Q6JTYUnQjvR68BLxUyHD6DRtvDgqVy0=;
	b=r3P2XZ7R68tRex+gKo3OKjD3PKllpiSQuMZ9PP+GwK5dF+Jdtf7hH8JdWNPQcBIGPwpq
	 jRrgf4y4/PbVZa6zzS4pGl1RFal6D7Jg4E9+oo4gMQ212lWmJ7xtC4vq6qu+npH6rZqb5
	 oVH5mOLI4go/aLAMP/aPotVsUAUaW4a3GWu3rpgZNNAEUapp6ejpWVTZQZ9Mv12vGpLeL
	 bwmiaoDSNg/RT63ulfJmsZbIYOJ5OsMv+Bc7CeeUktVMB3ZF9I6mAtG668Qxcxp8NTSxM
	 5K7aZWF6qeZyPdEY8odzXfet5NSJsH3bKYaUb0kP9mAclm2j2JSWyVpQFGZpML8aKxQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798626243;
	bh=kFZqMHfU0Mr0Q6JTYUnQjvR68BLxUyHD6DRtvDgqVy0=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=O5W2GsZHWwCCNIMff7E0BdcnUIzn2e5oH7nFmShUDjvtLeQwep3kbOc/C0oDufz6d
	 i+HzvBRCYvgpBBUhNRHDcGKIuxvFJRX6OHiGtG3t26jsrY0bORAAsy4HDkv7XbJze1
	 AW1GuFN+usCwq6kDDeL4QxWsdDnVwqi+FATQvxnJnxU2v2WmwzfeoKrdKDLzrM5/ac
	 GksZwpfPOkhJ23xfR7cuJ61xp+d6qBgUV1cv4WVp97zxK9xZilHJ1Mwz2E4XbgZuRD
	 e7Iodrcz27TwLe++L+wOk2bTUWnhnzwyiku8PRD1Usfmo/EwYdcmzR+3cQ8GkO0U7a
	 XhohfcOl6YyDw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 80F6A40525;
	Wed, 30 Dec 2026 10:24:03 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 9FEF5D7
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 10:24:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9187A40200
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 10:24:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RnQhrJpWSAR4 for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 10:24:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 63199401FE
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 63199401FE
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 10:23:59 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 28F491A1CB6;
 Wed, 30 Dec 2026 10:23:58 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id F2822604C9;
 Wed, 30 Dec 2026 10:23:57 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 004601155006C; Wed, 30 Dec 2026 11:23:56 +0100 (CET)
Date: Wed, 30 Dec 2026 11:23:56 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org, James Hilliard <james.hilliard1@gmail.com>
Message-ID: <azTbtRM93Eye6Bks@windsurf>
References: <20261230083321.2125904-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261230083321.2125904-1-yegorslists@googlemail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/python-pynacl: fix build without
 host-python-wheel
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Thomas Petazzoni via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 30, 2026 at 09:33:21AM +0100, Yegor Yefremov via buildroot wrote:
> Backport the upstream commit that drops wheel from the build
> requirements and switches to an SPDX license expression.
> 
> Fixes:
> https://autobuild.buildroot.org/results/623ae9844224b9a1e275f6a4927672739eea6eac
> https://autobuild.buildroot.org/results/ad1ce6e8b0cf0ecf7e26365d1ceedcfd0d89ec1e
> https://autobuild.buildroot.org/results/e900c6202e405037c84325b54e82d404c3df39db
> 
> Fixes: 13b242fdaf777fb85fc3bf10ee77007816954705 ("package/python-setuptools: remove obsolete wheel dependency")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>

Applied to master, thanks!

Best regards,

Thomas Petazzoni
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
