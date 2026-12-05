Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8790606A336
	for <buildroot@archiver.kernel.org>; Sat,  5 Dec 2026 15:00:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=pHOg4RUP;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=AAKlavWl
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9A70581339;
	Sat,  5 Dec 2026 15:00:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VkNb65ELN29u; Sat,  5 Dec 2026 15:00:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C392E812C4
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796482852;
	b=TofU9CpLVD2gF9cdW75hOs7pVAvZLf2SJJ5quRxvWlf+uoFa/Pv3hGjn1ZlHbEetOeRH
	 j4i99QkAbIFApQlwf41Gb9b8hcHU6mPM4VlDzfF6zSx0U01CxUEcMZEu/dj/weBLVcSCo
	 +BtH6Z/bS+rQ1R/EYsz3dCRTh4CznxZoMD7JzQ/AOXPmqHmhiw32G+8pcNFqyAgmUoYVY
	 KmHMFHpZenmShnSfoCTqd44M/nr8V+r3Bt2wJBAAh8J3IJeHSKnz0wK9iezlhG9sf66xz
	 PYif8++0F1ww2rRmsFDjACC2QmEkRWwz0/anr3gcO5/fLe477V4zNdYDhqFdQ66IdGg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796482852;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:Received:From:To:
	 Cc:In-Reply-To:References:Date:Message-ID:User-Agent:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=/5uoJPdEm6vfG7Kg4h1XcZQJu46icLQCWCoycsOFJXk=;
	b=cK7yJvKgtf6BAArn34kmnvC1fKUKCOe0Ke6xh8xNmfacoiXXT1N3Z69h1QYw8qRO1J8P
	 dvjfwUK8OqPmQVVuKGMSZEUXoMhxVZV4F3WwPhnuEOgdWE2iDDPFwH59fRq4dXqP0dY7l
	 QsGC5vE6uIIASFvQ0ZzxX01b3Y6l0boKlNYO853J3jV3btI6CO9FeelGgmuF9jqBKsU4R
	 JYsJYuMs5YOalD0h60EzGd2uHgFclzny6yH5cB3sCoEJBINpUtly7gfIZfrjA4eLvoFqX
	 PF/vR3yiqq78cnDNMij1Zn2Zr/gh6ES58T/Ez8y3LzR/VUKfwrrCNS19Dwgv1ttyNvA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=none header.from=korsgaard.com;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=AAKlavWl;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796482852;
	bh=/5uoJPdEm6vfG7Kg4h1XcZQJu46icLQCWCoycsOFJXk=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pHOg4RUPsWjeOnQI0M4+UvqF2hM93oJO3d6Ps+BrSc8knof2M9QtTAtIKtENAhLzr
	 LiCmFLXOR8fJQ7d4J3d+2YIWg0ZoLPGCwuQHvXRUgVnEqwU6V7v6RJElX1S2fiNbcw
	 Rz+t2JBSjnC+dwj95s+Q/qVunUQ5QZxKZGaLQgoqrmgTU1nej24HITOo3x47VHaOQu
	 7wdTW+OZ/Jy7UtEoMMLhAzNpKL6ljFZi61PllmPw7WHKlrZld9jbiYon2L4dOZmAxn
	 RZOeWNazkJFMpm/GG8KdGekm4247XsjRozdKAmIizMAP4QwqjjsDp94iOPGpb6YIG4
	 2pbTW9AOIaN/Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C392E812C4;
	Sat,  5 Dec 2026 15:00:52 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id ED0B52A8
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 15:00:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E992A81221
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 15:00:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id r6jIv4LP_4u2 for <buildroot@buildroot.org>;
 Sat,  5 Dec 2026 15:00:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CBB3F80F89
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=34.202.193.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=34.202.193.197;
 helo=sendmail.purelymail.com; envelope-from=peter@korsgaard.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=purelymail.com header.i=@purelymail.com
 header.a=rsa-sha256 header.s=purelymail1 header.b=AAKlavWl
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by smtp1.osuosl.org (Postfix) with ESMTPS id CBB3F80F89
 for <buildroot@busybox.net>; Sat,  5 Dec 2026 15:00:48 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=AAKlavWlgjtCZY8Fymz0tdz9dtTlT9qh8vnJDXiRknxJfvlUAjUDeoXNNY2qj2l4FIxA2kgUA1/m5xFFI3nq0+Bgan91Lv7wb6CheqQFXVpxemPV6zKS6zUm+givZe0fIhmwtGJwyHjRNOTEzCAEI/gJS1I9OeW+YHNLZXhmghYTkLSTma6bD9ZNj/8aq0W1MsC9l3IEoPv9qjcTietr5cqahRSJaUoOPK04B5Z8x+kx2BRBWhmUptNBdxnSEml6BSeSXIF+I3IrLIKkjPsQKzj6ZezS7YZeGU3sb74zJ5DYwDPE+mCOlomul2qHpG7n+aKWps2Coi5i3rFoLQw8YQ==;
 s=purelymail1; d=purelymail.com; v=1;
 bh=i3SLWDN5xxcOQnxBr/wDKDCH/nUHyNpt1kU1pxDHsBw=;
 h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: buildroot@busybox.net
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 1400265380; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Sat, 05 Dec 2026 15:00:44 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
 (envelope-from <peter@korsgaard.com>) id 1xZrFj-0000000CFAj-08AP;
 Sat, 05 Dec 2026 16:00:43 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: Francois Perrad <francois.perrad.86@gmail.com>
Cc: buildroot@busybox.net
In-Reply-To: <20261010155058.2782-1-francois.perrad.86@gmail.com> (Francois
 Perrad's message of "Sat, 10 Oct 2026 17:50:58 +0200")
References: <20261010155058.2782-1-francois.perrad.86@gmail.com>
Date: Sat, 05 Dec 2026 16:00:42 +0100
Message-ID: <87y0a37ox1.fsf@dell.be.48ers.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH v2] package/prosody: bump to version 0.12.6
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
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>>>>> "Francois" == Francois Perrad <francois.perrad.86@gmail.com> writes:

 > Lua 5.4 is recommended for this branch,
 > Lua 5.1 (& LuaJIT) is deprecated.
 > see https://prosody.im/doc/release/0.12.0#lua-version-support

 > an usable /etc/resolv.conf is required by luaunbound/unbound
 >     /usr/lib/prosody/net/unbound.lua:66: lunbound.new(): error configuring 'resolvconf': error reading file

 > Signed-off-by: Francois Perrad <francois.perrad.86@gmail.com>

Committed, thanks.

I see that 0.12.x is EOL since June and there are a number of security
issues. Could you send an update to the 0.13.x series?

https://blog.prosody.im/prosody-0.12.6-released/
https://prosody.im/security/advisory_2026_8112eaa9/

-- 
Bye, Peter Korsgaard
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
