Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3369D606A31A
	for <buildroot@archiver.kernel.org>; Sun, 20 Dec 2026 18:13:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ipYkIAQH
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E381960603;
	Sun, 20 Dec 2026 18:13:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id z23c6IHRWzPg; Sun, 20 Dec 2026 18:13:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1E60160623
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797790419;
	b=j/1wzCd+uHz/CLHxtNQ2X4zcHAbLIFga8OSD9mLlOwrrg5cp8qLfU1clp/ArRFoce+ee
	 Ckz+Nhqohkwz90aACH5Rr1y7FhdBBgSdE1067iJLwJ51VSYVERXZrTrsD/k2TOsvwXqAj
	 8BpdCfOyBd0PHnscMKqbiz192zgcKG6RmTgKEu8OkvXY6YBSQdF5dcNAKmOis+pjA5fNe
	 l05PrUqAqqwlH+G1oBDfy3LeXDJdT3isqqmqmlBvNcgbDoP3TjNpIYCC/3iK4IwYDCntH
	 JBCENsgWt8LtaxX7GptbiNIlNbpoWOtC+V2HkXvhJfMwATDMPxiBRHXV3QbF1acSeKA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797790419;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=TptZOuznpvM55I10nk+mWT5PKdHEj5bRt36FLEGYGdA=;
	b=pmzIjtCRnpdbp6mdPsYQkh3yiXmxVqJGLQKNgZOl/XqVL8un1jc/4/s1ZxU0Es1swDES
	 v8tMj+12VPNglJWZX6WrWka+PjT3fR2FrhaMhmTpkxloDmZr+J6QN0HX2rk76lvR+I3yz
	 61kuSg2Cg3/f6rgMNWb7abuXS6BEEsh3f06SJoxwXhZ8W87ngoO01YfJWgtVhn/OYENiy
	 AgJZHPV+6fVqlkNp+zgiwWzPXP3YQXDcKJn3kYBdqzqkzw265nu2+Awn2QiZPRaeIPMjC
	 NGl8IXGCMK9t3ZWcxrzRQNVyr6g8wLyF2cUfjY3JTGmrlWgryHOj2oM+ZNudi82vBOA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797790419;
	bh=TptZOuznpvM55I10nk+mWT5PKdHEj5bRt36FLEGYGdA=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=ipYkIAQHtfOeCtgHYQNQKVYC2Ynf892konc3Q3k2pZ3jrPPdB9Sa4wzkTXxWffvgM
	 lw9/7EKzkWNhnyqSFwL5Wb8ORWkQSzVjCeIt/GAxWfADLkV0W8+2UqKVbAfyI/oyrW
	 alY2PtwGkWNkD3DOPru6EybEDDZjxUJeZ81fa2Ge4CWErQUzvdj2TIYhZJkb1SkyHS
	 aQIMXk9hAbMJMRGix2H/PRu139hA1AyBtmGkO3P6OrdXq22OQy2+gvvbP32JdAsMb0
	 /3mp9RiorM3PBlxEZU8la0NIMZqom8YJKIEnc1SGTVucq8tkhKN6Nqwp6xIJYwy/XN
	 JkGS8fLWq1vRg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1E60160623;
	Sun, 20 Dec 2026 18:13:39 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 491BED32
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 18:13:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3A52D80D7C
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 18:13:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jSLhBi6X1CJO for <buildroot@buildroot.org>;
 Sun, 20 Dec 2026 18:13:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 70E7380C64
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::11;
 helo=smtp2-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp2-g21.free.fr (smtp2-g21.free.fr [IPv6:2a01:e0c:1:1599::11])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 70E7380C64
 for <buildroot@busybox.net>; Sun, 20 Dec 2026 18:13:36 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.4])
 (Authenticated sender: ju.o@free.fr)
 by smtp2-g21.free.fr (Postfix) with ESMTPA id 51FE32003C3;
 Sun, 20 Dec 2026 19:13:33 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sun, 20 Dec 2026 19:13:33 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 19:13:33 +0100
To: Francois Perrad <francois.perrad.86@gmail.com>
Cc: buildroot@busybox.net
In-Reply-To: <20261207080319.272934-1-francois.perrad.86@gmail.com>
References: <20261207080319.272934-1-francois.perrad.86@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <edf98bd8ae863b3e2e984a168d32f775@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/janet: bump to version 1.43.1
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 07/12/2026 09:03, Francois Perrad wrote:
> see https://github.com/janet-lang/janet/blob/v1.43.1/CHANGELOG.md
> 
> Signed-off-by: Francois Perrad <francois.perrad.86@gmail.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
