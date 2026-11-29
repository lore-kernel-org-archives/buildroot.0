Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFB26606A33A
	for <buildroot@archiver.kernel.org>; Sun, 29 Nov 2026 18:03:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=IZ8AwT50
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D0F2960607;
	Sun, 29 Nov 2026 18:03:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mXylOh_s1hqH; Sun, 29 Nov 2026 18:03:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 54CAA60602
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795975428;
	b=C/CA4ehGXo1DHEcsd/L43zk3WOBybHw4qrwNKa9cgEqgoiuJCesS1E9agX+o3i5Zuu58
	 c6p1IOkeXojFoNLZuIFx3W2Z+CgKhzLXkOui1hicBO3eHg+HH/htCcmj7f43MBe5Zm1yg
	 1Pp6Lfdl55d9jm+mVVxusCrIRQp3pwXFrRvWqBBWZ3ij9A7lDbD2pCs31LQcgG2qkVLJb
	 r684nln3Ek+LYkl3G7wU5JF13gLNjsOtU1BtUUn/Ie7S9AZLOuTKQICZN0iEMzAfbJqc5
	 P37BXvxXXlwDGvtwom3ZllZKWMLwOoE/UOT9ueGfkeRypNBnaGyvbEG4rnkXLwz5Sjg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795975428;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=Nx7pxdsdAFkbTXtCVVIeETPbtAzxYFx6tf3a4Yg9mug=;
	b=X51zJxUWPryQmqzWjcaLKuplK7+lqZP7lukXB72yVPcbV+pWY1leGseZg4c8T2ZJ5QYc
	 M3yc3WB3wrgSfjTIU2rS2t2UjON8Bm0AQI/gbN2TH3ZtzSu1WryejvxTZyGGigwaWVXHI
	 4Og+ZSaD2n4mHte1lfkW4+rjNRx1clnph1cC7g/YumDtcmfnl9knUTTDFYJ9j7r3qR1MS
	 dN5YRqzJdmTppL+XJ5xSItN00jH7M7cAH1Dvb1lOR68n2eXRQlVn51zXkO5iwyuMZ4JJz
	 174OUJ1k5mPxjjczYPNm72pvCZrvfa1xtv9sB+dcDz7D0JRTi2Qk4ZiiX86Y8Wg6vCg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1795975428;
	bh=Nx7pxdsdAFkbTXtCVVIeETPbtAzxYFx6tf3a4Yg9mug=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=IZ8AwT506El3MyoNdexc0KxQiue1WBCO7BsH6BZSVh9UX3nEMHQQipG2Nc566LFSf
	 MtEOxrg00N8+lKmMKFplhVOR2nGHID0Ii345ozKx2tIR/22r0AFGnbjfAxsOTZFN4v
	 1pYjNRp1WDwNGX/19CMymr+mXbythWv4jc8HXjetTUgXzBAuzoIDFU4+sCfLeaPCss
	 gxxgEDdStftL+0I+fiMVZVr/2zZKsNMqWTKBzsKlOgzU6TGq0hz8Ly01QHlcOYatqO
	 CF4i82NZau3I3wQwE0OylLwQTIXkhilr9syy56PVORkiXegZ2MXdktxqHYJX+XotZW
	 phgEFRmsAjoJA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 54CAA60602;
	Sun, 29 Nov 2026 18:03:48 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 2F07F2BD
 for <buildroot@buildroot.org>; Sun, 29 Nov 2026 18:03:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 20A6060602
 for <buildroot@buildroot.org>; Sun, 29 Nov 2026 18:03:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GvHD2zIvThG7 for <buildroot@buildroot.org>;
 Sun, 29 Nov 2026 18:03:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EC93E605F4
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.3;
 helo=smtp3-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp3-g21.free.fr (smtp3-g21.free.fr [212.27.42.3])
 by smtp3.osuosl.org (Postfix) with ESMTPS id EC93E605F4
 for <buildroot@buildroot.org>; Sun, 29 Nov 2026 18:03:41 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.2])
 (Authenticated sender: ju.o@free.fr)
 by smtp3-g21.free.fr (Postfix) with ESMTPA id 77CB813F861;
 Sun, 29 Nov 2026 19:03:38 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sun, 29 Nov 2026 19:03:38 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 29 Nov 2026 19:03:38 +0100
To: Peter Korsgaard <peter@korsgaard.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261129151325.480893-1-peter@korsgaard.com>
References: <20261129151325.480893-1-peter@korsgaard.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <2c47038cb06a484e85c16103b633b90b@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/screen: security bump to version
 5.0.3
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

On 29/11/2026 16:13, Peter Korsgaard wrote:
> From the release notes:
> 
> 5.0.3 is a security fix release. It includes only a few code fixes,
> types and security issues. It doesn't include any new features.
> 
> List of fixes:
> * Fix use-after-free in FreeWindow() when a window has several
> * Fix uninitialized buffer with padding escapes
> * Restore rendition attribute modifiers (bug #67154)
> * Fix off-by-one in resize CheckMaxSize guard
> * Encoding fixes
> * Manpage: correct rendition syntax and examples
> * Security: add SocketPath size check
> 
> https://lists.gnu.org/archive/html/info-gnu/2026-11/msg00007.html
> 
> Signed-off-by: Peter Korsgaard <peter@korsgaard.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
