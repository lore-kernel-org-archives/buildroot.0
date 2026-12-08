Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 078D6606A31D
	for <buildroot@archiver.kernel.org>; Tue,  8 Dec 2026 20:32:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=n+MKN0MO
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CA7F080E1F;
	Tue,  8 Dec 2026 20:31:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yacyXTLX83Cf; Tue,  8 Dec 2026 20:31:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 078E580D84
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796761919;
	b=kjB1gcLBaKbdCAuJNMk0aqmomeNmC1VgZnmqp1Vr1aX/NKXko6xTSJRAWzGqIdKeJQ+N
	 0ir6UU4+/9+rnsOMVEQIfK5/FnrO0IU1iYaPJin/79g8J5pXSV/EUf9QS9Eu7EanoECvW
	 xSLGu9t65Fqttsesv0SR1OoeRKmZMfyf998rBwtaE9acQNIGct/q09p9ukKSN1ZJy1hZG
	 cmOYXAjATwDvJMd2W72VV+f60+P8VtBmat2l5stFihepl6SZn/sJzjlaO+csV11QYSonm
	 ZZqY8FuzEV3qslcKYmIuII51fV+ZD8tm2TK7Qb/DC8nf6Cqod5a5c/kVd2Gld7pHxig==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796761919;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=SazOJ19xEoeMop0pmiH/JizisQH316f6YIPbgzLMGUY=;
	b=eqB5DbCStfUp7lxgblsOOQgLnxrW3Nt8ITvGraZdNv0khHOxtxEw/wxwULKhagxpOyq7
	 6FHJzFL1sqXswihth+/eTQsLsYHs6tUJHQMAEHrD5LeRIdwBTc4dsmuP/NibCMYwKAwXl
	 ZuMx3Mf3ddURAuj5wQLEcoLFmPkZUo8pFqyruMMdDEKpwm70uzJNwRhyABtjG+/wobwbo
	 D/zqk/KExgLIGS1fpalny4UmcC9vMPbtQ2k3OkA8Kztzvi3YDhOxifSxHTUIUZBfGjnV1
	 puqp+tRrAG1L4F/muGbxI7NOMLNNT2OhwmYUj2dvYZwfTxc9TtxCr16PU3xW0fKMqvQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796761919;
	bh=SazOJ19xEoeMop0pmiH/JizisQH316f6YIPbgzLMGUY=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=n+MKN0MOI93fMs/ZS2ftxyOm4wG+lxdmzQ08Crw/JmHQAkdlLgvu3TfgZaq1SavIR
	 fxim5vyBrX3/Vy8IoPk0YJWR5T6lcfcWANznIjB7g0B7n58v8+t8Og5tobbmmuNHHV
	 9U5v11rkQWubkxjzFG96+p5fKd64ku7ag5ezzW67AqvjNV6Rx70BP/dKTd2+5AgV4d
	 0wQl66ro6OIBEBqD8xdZhoi+7jeUZrUDbHTQivcYUzZ2/dsgEsp1VlH2VDAHi0N8xZ
	 cPtL0QIjOotKGgx+GQx4Kc9sCwz+EjF+7vY7xfyW/Ad4LyNa7cwG9HwOA31U3PMFmD
	 x+NUY8AFU+owQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 078E580D84;
	Tue,  8 Dec 2026 20:31:59 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 82D7B37D
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 20:31:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 69357606D9
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 20:31:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GubmG_iCAVqT for <buildroot@buildroot.org>;
 Tue,  8 Dec 2026 20:31:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A1AB6605E7
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::15;
 helo=smtp6-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp6-g21.free.fr (smtp6-g21.free.fr [IPv6:2a01:e0c:1:1599::15])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A1AB6605E7
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 20:31:56 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.1])
 (Authenticated sender: ju.o@free.fr)
 by smtp6-g21.free.fr (Postfix) with ESMTPA id C8DB3780375;
 Tue,  8 Dec 2026 21:31:53 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Tue, 08 Dec 2026 21:31:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 21:31:53 +0100
To: Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org
In-Reply-To: <20261208063527.49854-1-bernd@kuhls.net>
References: <20261208063527.49854-1-bernd@kuhls.net>
User-Agent: Webmail Free/1.6.22
Message-ID: <9a6b8c4be2fcec0d5eaeef3aef4aed0a@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH 1/2] package/kodi-peripheral-joystick: bump
 version to 22.1.0-Piers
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,TVD_SPACE_RATIO
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 08/12/2026 07:35, Bernd Kuhls wrote:
> https://github.com/xbmc/peripheral.joystick/compare/22.0.12-Piers...22.1.0-Piers
> 
> Signed-off-by: Bernd Kuhls <bernd@kuhls.net>

Series applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
