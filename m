Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94CFE606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 18:17:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=F0JwNVPi
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6869480AE8;
	Wed, 23 Dec 2026 18:17:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OEWM7KkfXQEZ; Wed, 23 Dec 2026 18:17:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8084381046
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798049868;
	b=Jg5omi9APihqxWDoSzgcdQ/dHxbLxNpT87QbEPqDKolCeiLtq//mRZsNn8W/gG064op4
	 ShSfKsFH0Z5p+w+SgPZ8n2hRdbCLv3xAh7pHtpiPWTvAqRC9O0v8l3O+78on9PkmX078x
	 utstENYvNrgVB9F+pqrFRHX1aNRKO9jeOPd+E79fKSknl2XejeT4NjkW0vcZq1HjfUDCm
	 gjcorm3eZlHyCDA2hzlriwC2FE9o6nr134ZW1F/8Gkg9ptp5OA/RyberMTcM+WiiNFRQm
	 UovDoF4PksoNV4ZxBkY1Ce0nHDXd3oz6FQvCBrXuhdxKpwD6SlfHGMshTD34LbHCXoA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798049868;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=MJiYNpeXCoWVF6D5N1ytMc1OpC/EnBfJjLVEb6QoYow=;
	b=MMQmbVbOjfSc+HnnwXxFONrxf1JQR0oGo0i7vSqEhWxfvTcQY75XwEkEqBMY1WsF0qWb
	 HFvnKmVyw1Vfy+5wl4+0We9MtfUXSXx3twaOnPTGgvniOhNlobsdaeGdSGo2t9+x517Ix
	 M3bxDZTNGmObjODGYrkmQNv18vdJDw2mS0xfhq4t7LEZjPt2a2p5tbXuWSKpe9AQjpNuN
	 AMqMJfHf5HwPl8dKLS5qI4S6kxbZQ6bpj9JkXavIDyUN8KB71LxLJ04McEIzbnlMSihbd
	 tJqt2BK2ucxt9F936fo6AqyZI2ekwuTU97fw4IB/GbAVU6HhVlgQewp0hrlhY31u7bQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798049868;
	bh=MJiYNpeXCoWVF6D5N1ytMc1OpC/EnBfJjLVEb6QoYow=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=F0JwNVPi5Sewjg/yGm40WfEhbFB6Eey/ykX16afrbhdRcpkBCunQweZtPYD9NeD3W
	 4O1/M270Iy9c3IbN9RXeZMDi9vP2DH+Hc4eM7X6z8YeXpk66PaQ2juwPLhNuRG91JX
	 IAYagI1fw8BNaiFId2spCPg0UnuzYglKtcjYgpeMss7osxNKPebDdh4szqehpyZI9j
	 89JhRx1C0eOnq4bUXALOo33NKQ5hszyIgmAL/Zd8LvgXJWMV3ZSEcgVcNnOepP+WMo
	 S2suWz/ivm3OflgCBHv1YKT3D6qOe7/+LIEaq+b+C88nMKRIFIJL9gtgP+VCyV/M09
	 KDFWKaY+7uC/A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8084381046;
	Wed, 23 Dec 2026 18:17:48 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 351881A6
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 18:17:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1B62281076
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 18:17:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MwxmHR2Y9HsV for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 18:17:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E352780AE8
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::13;
 helo=smtp4-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp4-g21.free.fr (smtp4-g21.free.fr [IPv6:2a01:e0c:1:1599::13])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E352780AE8
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 18:17:45 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.3])
 (Authenticated sender: ju.o@free.fr)
 by smtp4-g21.free.fr (Postfix) with ESMTPA id 42AB219F5A5;
 Wed, 23 Dec 2026 19:17:40 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Wed, 23 Dec 2026 19:17:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 19:17:40 +0100
To: Alexander Shirokov <shirokovalexs@gmail.com>
Cc: giulio.benetti@benettiengineering.com, buildroot@buildroot.org,
 thomas.petazzoni@bootlin.com
In-Reply-To: <20261223122039.630178-1-shirokovalexs@gmail.com>
References: <179802256965.537030.6908398119581504600@benettiengineering.com>
 <20261223122039.630178-1-shirokovalexs@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <54d1e938efc18758eb9a982d6d9f6f40@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH v3] package/nnn: bump to version 5.3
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 23/12/2026 13:20, Alexander Shirokov wrote:
> Changelog: https://github.com/jarun/nnn/blob/v5.3/CHANGELOG
> 
> Since version 5.2, nnn uses __atomic_fetch_or(). Add a dependency on
> BR2_TOOLCHAIN_HAS_ATOMIC and link against libatomic when available.
> 
> LICENSE hash changed due to a copyright year bump (2025 -> 2026).
> 
> Signed-off-by: Alexander Shirokov <shirokovalexs@gmail.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
