Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69296606A31A
	for <buildroot@archiver.kernel.org>; Wed,  9 Dec 2026 21:22:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=SHjmGBvv
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2E7A380D3E;
	Wed,  9 Dec 2026 21:22:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dV93h5bJf3sU; Wed,  9 Dec 2026 21:22:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2A09181046
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796851331;
	b=mntackIS+vJ96tUrbUoG4DWWyMQq5//8vpQ/5f3U+hGQ12hkgW7e4iMVu0MgRizcEvP3
	 Gf95geNfHTTCdWYU5JRF/ZljTPiapkAhoKVpCLdPJ5V8h/nEGwW0B4Bky3iyrQK/8hAqn
	 2BsWIZQfjsqHgeqjiLnNlS687jhC5iOYkebt0D4IsLI4VHYGRF0QG7/g5mAjYrfay1ldU
	 9fIOxMPdiDFySoqK5zijb+nQEvM+wHKnluO28fMHZlRRLLraGUF/NYZjFdEBYDVNFFl1a
	 thhwtOG9XC2/Y78gf+8+U/YdBBhtthZsm5JF1yT76bErZ/Lf/kigE57hwea0KAFE2qg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796851331;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=3u0r+IbYndYXANz3L3ab424ZdXUTp1l30nGzWYk2DLc=;
	b=WzA7mMyblcgoM2toHu/88Zw6Ct3kqCQm79GboQHOtwTt4fuHx2Sat+D3U4r1nstd7aBA
	 2mX4n/7oVYoUc8XHuC25e/viiYUMzLodSUHv1HNf0xt3YgvXmIeppJyXc0C28exeZ+rnj
	 Zp0tZ5vaPwBc9077tQUxmMAJs/t33qfySRXObRoVDYLVyP6qLPKy+RBaxfJ/5YQ++tXbX
	 eQKeDYMlN/dTuIUPBSrYQLH3FWk1Nc84qlobEnvP4+4YseW7fhxKbizA+j+omCnsiBInn
	 9T+wHjxhxtmcByKPB1gpbnUdtW5YclGU8RVcCU868py7u/rw2f8/kRQceuEFqPjmD8Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796851331;
	bh=3u0r+IbYndYXANz3L3ab424ZdXUTp1l30nGzWYk2DLc=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=SHjmGBvvNPzCL3izyu0CyrZx50DYE/U+ouUWfzRYp/TmBUszjDTgKtk4Ur7XNyan9
	 yiLnhudc8qKIpM1KEL5zdvuuUJN3IbAmp1ulcEkGAMsPK068XoBUGIaB+yLazwrFvw
	 XnWymm/Y/8Ao2bBcXnzMASLJVW0mz1YlQJFBK0pawnNm6wm0BqyiFYqB5TLGrAmACB
	 4UsCXKwnR8ZVtjNiW0SBwBc5odjzKdsqs2cj2RorToDxL1SHTopGqOr/uV7DEdyTEX
	 K8KWGFotNVuuRo0eIub+8m6v0xqtnEUrd2CbCZ1XI5KbrhG3L66TmzFlCwXAOERmtF
	 Bkrpgv5CCX11w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2A09181046;
	Wed,  9 Dec 2026 21:22:11 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id B4BF1372
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 21:22:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B261260B2D
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 21:22:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DsRNL5OR7bMV for <buildroot@buildroot.org>;
 Wed,  9 Dec 2026 21:22:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4106460B39
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.2;
 helo=smtp2-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp2-g21.free.fr (smtp2-g21.free.fr [212.27.42.2])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 4106460B39
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 21:22:07 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.4])
 (Authenticated sender: ju.o@free.fr)
 by smtp2-g21.free.fr (Postfix) with ESMTPA id 6F27820039F;
 Wed,  9 Dec 2026 22:22:02 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Wed, 09 Dec 2026 22:22:02 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 22:22:02 +0100
To: Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org, Joseph Kogut <joseph.kogut@gmail.com>, Romain
 Naour <romain.naour@gmail.com>
In-Reply-To: <20261209201115.3945579-1-bernd@kuhls.net>
References: <20261209201115.3945579-1-bernd@kuhls.net>
User-Agent: Webmail Free/1.6.22
Message-ID: <ca7c1d09a7ac523623d2bbfa83923881@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH 1/1] package/{mesa3d,
 mesa3d-headers}: bump version to 26.3.2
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
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 09/12/2026 21:11, Bernd Kuhls wrote:
> https://lists.freedesktop.org/archives/mesa-announce/2026-December/000878.html
> 
> Signed-off-by: Bernd Kuhls <bernd@kuhls.net>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
