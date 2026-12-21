Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 258B6606A31A
	for <buildroot@archiver.kernel.org>; Mon, 21 Dec 2026 19:38:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ESsZYLo+
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id EC8D14041A;
	Mon, 21 Dec 2026 19:38:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tKi7pfVG-8c9; Mon, 21 Dec 2026 19:38:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1C5C0403AE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797881896;
	b=S3Ec69flR0nUXSPKzw6XI0/D94tDgAnMIvYDie+dLN/asAJFINMbmvcLGInUb7oGrljC
	 rsNzz5cT1l/r9Hqcw3ss7RywvppGRxnyr/7ArkW3AQL23GT+4w5KqWQwHa86fWwfxiM7o
	 rFLiJgjZ7cndLri/u8abmXWxsxZ5im5HzunTn4G04nXai1LuTD9DQFpGh+vW3XZkJhwH2
	 JYBvrnYV6aM1FEqOFAjSwo6tDQ6S42uh2DWPoed3o/EqIFmn0bv0SoTo+YxGSqrcaVOzF
	 WVM7kqDriiZxftX0/AATogT4vpacXuLQtIPxuKQWQ2LBHzR6+LRN2FQExS8Ku2nW/rw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797881896;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=q5Rlx7ck1t2o3u8Uu2leQEjNEgmzR0Z24X1irxk92tQ=;
	b=IZUF6ukrfBkvY3tAEc4qa+1CQzPwn8feh8mqQCCw+CwdijS6NXIJixvJ1bCCEW5Ki9nz
	 mvvdXGK70JDLc9cGJPsYe8kL8neOneZhSmkzXDPMBu3Ozq/lLybc77xnvvgWrg6KBbAcY
	 EmvguFT4fj5wepahRHbtzp7hUOdh/aTsFg5achbJi/dVZoduZfzKM2e2IS3Z6tXQ3w/n3
	 1IdC185V2vO0wwh98q9SEN7+4g0pSBOCkiuoooje+H2dNKgM4DsARw0AUKfadhaI6s20n
	 UryhKNJSgiOhpGNCJWwwbEUhIcfDitM30OPotJbsl/rU112dgwQcLKUdEwHlEVOHSwg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797881896;
	bh=q5Rlx7ck1t2o3u8Uu2leQEjNEgmzR0Z24X1irxk92tQ=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=ESsZYLo++ayIshEOjMHLd5sJwN0sZKX6WvJ/dGSeGPNFKtflhLqHLXsTK17l+X+Wl
	 fp/luWYjn4ujMEgB9h8QlFtep3u0dGn5z94U1RdgGzd+636hzjGV6DhfeBfwBftlVC
	 aMhBhyIBU/hd+c2+pCvE3ANdS5kbtTLsQyPGUKNAe1OATrYRSavRbXLzZyc+gJv/kQ
	 q3YAgm78LJy5okKrNDGTTd2JDqhV+UhlerV2oD4tvXDB+oCn2BryqdK+Dmx+J4nOEX
	 p3MqbtKMusClctFv7LSKKLwXoWxigOFqhGjSFwdu0Yy8E01jehyfZOOMSG4VYRNpAX
	 Pf8Zr/5K+7e0w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1C5C0403AE;
	Mon, 21 Dec 2026 19:38:16 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 4F32C25C
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 19:38:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 4C141401BC
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 19:38:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sSGhgsUlzDgQ for <buildroot@buildroot.org>;
 Mon, 21 Dec 2026 19:38:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org D63B640173
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::11;
 helo=smtp2-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp2-g21.free.fr (smtp2-g21.free.fr [IPv6:2a01:e0c:1:1599::11])
 by smtp2.osuosl.org (Postfix) with ESMTPS id D63B640173
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 19:38:11 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.2])
 (Authenticated sender: ju.o@free.fr)
 by smtp2-g21.free.fr (Postfix) with ESMTPA id 771512003CA;
 Mon, 21 Dec 2026 20:38:06 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Mon, 21 Dec 2026 20:38:06 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 20:38:06 +0100
To: Marcin Bis <marcin@bis.org.pl>
Cc: buildroot@buildroot.org, Grzegorz Blach <grzegorz@blach.pl>
In-Reply-To: <20261221105246.942970-1-marcin@bis.org.pl>
References: <20261221105246.942970-1-marcin@bis.org.pl>
User-Agent: Webmail Free/1.6.22
Message-ID: <e012367b2c8e3585f26ed018ca92d50f@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH 1/1] package/bluez5_utils{,
 -headers}: bump to version 5.88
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

On 21/12/2026 11:52, Marcin Bis wrote:
> Notable changes in 5.88:
> - Remove deprecated gatttool utility
> - Add Channel Sounding (CS) support to bluetoothctl
> - Fix out-of-bounds read in btmon (CVE-2026-105460)
> - Line-buffer stdout in mpris-proxy
> - Expose LE connection parameters and stabilize bearer interfaces
> 
> ChangeLog:
> https://git.kernel.org/pub/scm/bluetooth/bluez.git/tree/ChangeLog?h=5.88
> 
> Signed-off-by: Marcin Bis <marcin@bis.org.pl>

Applied to master, thanks.  Since this new version includes a fix for a 
CVE, I marked the bump as "security". See:
https://gitlab.com/buildroot.org/buildroot/-/commit/ea505a0322263cd73ac78399d2b71ac304caebc2

Best regards,

Julien.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
