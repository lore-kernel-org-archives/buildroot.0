Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B74EF606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 10:59:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=i7acFlQe
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8CF5660C1C;
	Thu, 24 Dec 2026 10:59:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yxVfl_7BLjDm; Thu, 24 Dec 2026 10:59:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 7EDF860C28
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798109967;
	b=qfP87S7+qSbXTNCcchOL1x1vLQIJE4Xh9GqHlVTj4F3aIf1gYpiI6Pl+AWkZDGA5nduc
	 a4yaNL7L8VmT7W01Tdi3wkBmUozgbeFmRMJNMvW4o7wGTdzrFWQ0XPfSeafqqjxxsiJBp
	 wSuN6520DS7eF7pLga8+U+8iJltxV8I0JdeVnhCgymR8oSwBiThrFOY49mWB8Wmir92uh
	 ZyHKllsOWyznCoegwKU2zp0/YgJ4Figlqi1EDa0kd7T+aRexWjNJeNu6MnjTe5pOe0GCa
	 S8x5a2X97024sXAYArJwGM2SNfi0NV+ggeLesS7b1hvGsg8L1rRZfIaJpid9vgtOpUw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798109967;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=JWIHPXt1fUGNco4QKyuPOnT00xhjdElQr2+LsMrSuMc=;
	b=kaYnkzTwy7nUjXN5Y3wk0eQaxuJdaZLNsIoSyvRXa3+aF0H6ZTePa/iX9hkA/Jh/ZY8P
	 ywYObxBmTouFTWa6Y4hnn3k5MGgmLnPi4FXBYPIBin1+wXoUJGYRFRTo/gmyfhbDQlWCv
	 Vo+eCwYKNKqwgUrfAcIkA8X0KGL7Hnr7glWTqm1HxazVbkVR6TG0/sAtw7vi80vDY78bF
	 zsT7CXjkWiQNPlDoRkRiOUOHPhQNPkcYv8qcg7XHuWWUuwj8JJ8YGFIPVdUQ8CUxZ3c0W
	 UrdBieFl1f24cT6k6gThifu4BU99bqdnRcFqyNDegdKQPzGzgOBHK/fU6yuWCgw3+tg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798109967;
	bh=JWIHPXt1fUGNco4QKyuPOnT00xhjdElQr2+LsMrSuMc=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=i7acFlQe0mrKbwBijS9hj9JK203pwoA2LSx6H5HfwtE67L0JI+Ya7E2YnYXB4iruT
	 4MH213FbPRyuhiUAxWGdvnhY7UVJ/6BnNMb7rwMo11CDklZdW4f0Ou9xeUxwjMquUr
	 Ot1xoc6zyvPgbz40HXXnFSshTSDGnJuTVTjcysb6Yjg1o1xkLdj+22j79O2udoFzqU
	 neJs7eAa6pdJNlGkd32/wZECnjtNuIcK8+qlACRQGIIYezDgS3aDZUZvciv4va9aBl
	 qHlgRkar5w1HpzhnrA9+Y/BFJpSt7fkHdMo43bBn9jkci23i5xTOIP3aJGk+GHDvjk
	 J1RZ0Ba5sM2gA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7EDF860C28;
	Thu, 24 Dec 2026 10:59:27 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 1EF64330
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:59:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 033BC60C21
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:59:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3iyv_-miQ2qU for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 10:59:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org D4F9260C2B
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D4F9260C2B
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:59:19 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 7C2B04E41A4A;
 Thu, 24 Dec 2026 10:59:17 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 492C9604ED;
 Thu, 24 Dec 2026 10:59:17 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 43824103C1AAE; Thu, 24 Dec 2026 11:59:15 +0100 (CET)
Date: Thu, 24 Dec 2026 11:59:14 +0100
To: Jun Yan <jerrysteve1101@gmail.com>
Cc: buildroot@buildroot.org
Message-ID: <ayz6_avW0929hy4x@windsurf>
References: <20261224090512.202862-1-jerrysteve1101@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261224090512.202862-1-jerrysteve1101@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/fastfetch: bump to version 2.73.1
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 24, 2026 at 05:05:12PM +0800, Jun Yan wrote:
> The nouveau kernel headers fix that was carried as a local patch is
> included upstream since 2.73.0, so drop it.
> 
> Release notes:
> https://github.com/fastfetch-cli/fastfetch/releases/tag/2.73.0
> https://github.com/fastfetch-cli/fastfetch/releases/tag/2.73.1
> 
> Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>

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
