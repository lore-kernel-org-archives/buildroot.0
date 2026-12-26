Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D8E6606A31F
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 20:07:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Xh9lUYIL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=LD0MBmld
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 05E0E80BE8;
	Sat, 26 Dec 2026 20:07:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kd3eiJVDwsqD; Sat, 26 Dec 2026 20:07:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 2F30180BEC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798315638;
	b=LafBfeQNr5WyG0Qzcr4CG4vUCk4uTpOJKtWw3+hwQftYyX3saR2TP6T5m1Ad5g3FEIyT
	 bp/Hl+xWn4nvp63ktRIa19s+qM9IkOheceEI/zGpl+B5dOxYiIDZ8bGjKXNnQoD7AJ2ZE
	 5695DBC7xN3zSADZMQwiy2u1aiASFe5jT3PXuvDVmPzN/5lfHjaikBJsmn70oBvc1zO60
	 cNtup51QBF3/KCWrTrsdFTnvajbMqH18mYqc3IvAQ2yGWNq0z/+VJysuo6zzYbDloc2Rb
	 14mMi+4Pz0L9mSjiYa4ZdYsyKR48qFdFPmyALgK93e3BjPp/B2KZ+HsP4uC+pwreFyg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798315638;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=1d0o89ZacbABdYQQBucGfl5iAo3L3wAE+jOwwDvjmow=;
	b=mYbIyCsFSU2E0FuJW32SIaiPnIl1aSbVoSj9ZqA6PsjsRPErgU7jZ7VjfZ7phM7uEAya
	 UR3iOvI2XBltCKjA8qtBh9BmEPpVPqqsPBJynNqGpgtTGcUFo0jov/k8mEn/HythbFdsi
	 KuPXM0RxEERyLPfxfnuElJ6nDj2opkPXcqmUx7Yj+8Qk7oESAu56u4654JEh7G9r3Fb8c
	 Td0LhL95h54icYP6DnhGQN+euCve5/lywuwnLqZnaNo4t96/s/sCRa7XTh/2xrP77yeFf
	 zC1ypZ0ItvITmFtBkrVkGVSmwzqgTzEomNriScv3fIxV6Xaxqxen5fkO2A7qlIZo3JQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=LD0MBmld;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798315638;
	bh=1d0o89ZacbABdYQQBucGfl5iAo3L3wAE+jOwwDvjmow=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Xh9lUYILcMH0Jx3O67ref61r/UfLzlNPctzauSDXKmGnBQDuANv241+3hnaZts7wl
	 hXLFtsteo16FlMTCP+z7Yr35/Ya2c61qhD+ENrmqczBmpnWZlYWD4rFsZSoSg5VYMR
	 jEAymAUXELK442qU+NJms31R+vUbx+yrg4K1XouEG8jNf7Ra3w6qO1Oj5lqIKGBWBJ
	 Rx7lHqRoWXxvgc9Vmf7BANueaPbL83YAm7vAola5QssJSVvgiZYYN7K8lNnBQ4c7zB
	 NnKegn9y2eXULE9TlR0wqLpvaLd8UY54vuoF428jT4NaD3fiWWIfz2o8JocdGMsX8V
	 wiqq/lnTbSn0A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2F30180BEC;
	Sat, 26 Dec 2026 20:07:18 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 8B44BD1
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:07:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7D0D780A98
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:07:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zIZyXJc4P4Rz for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 20:07:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 886E680892
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=LD0MBmld
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 886E680892
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:07:10 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hY2kx9vAxct6mhY2oxJEse; Sat, 26 Dec 2026 21:07:10 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798315630; bh=X5MtYRGRJwTLmLRjy5MJFTeRWjcT/RN5GcbVAu+dtCk=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=LD0MBmldoHBxVJ31UQbcJ54aNORlT5GoMVqn2nGdsRELzpTEnZZz7lg035M84M8hM
 OGuzLi5q1hOir6YeD94Sqhtv9cLk6/W0G+GBwBVTAoKPoXi92DapnyMuqtpX+N6kO5
 ohdt3RifNxbvPVbhPpZziuVS3Ft4Vx87Gfsxu+rqkcGnAgc7YSsbHZlMQVJyS50yQm
 J1c+sn+RAYA7BsJQmmkwG/fTgORcs6je3LmdrTOpMwTBxwyYmFhaF+1VRE/U0dTPgK
 7l8Fk7eOG8P7KcWTmmLtTh36zCiTtYodclxEzDkygB9Hp+xj2Uf2KXJr6oMBFAKJXu
 rtxtHKsKeIZIA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Adam Duskett <adam.duskett@amarulasolutions.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261126110027.308073-3-adam.duskett@amarulasolutions.com>
References: <20261126110027.308073-1-adam.duskett@amarulasolutions.com>
 <20261126110027.308073-3-adam.duskett@amarulasolutions.com>
Message-ID: <179831563015.1338684.13040592637429959476@benettiengineering.com>
Date: Sat, 26 Dec 2026 21:07:10 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfF7gKZW3lzGIY+tndWCJb78XgSzDDmBdveR0aswOCHcZJVymvX5hDCyBQ5uMO8m/Zf1Px0g+PYWClnA/hPwLqcWkNDG7JAY7DGBtAGeGGMJ6hkXzAYqy
 pMox36b3EWsoRuaDh+auQG0tgP+PKGh9+u5wAe4MwKgvstYTxCXORVumO2nKSPbk+Ypja30mHe/Vb6C5ICZeWVlYCaGSGQtwD247vzimPnQNIwJuMEhnnUxC
 L3x5HH88LOIcw8Tvbzf2lIpGR+Z3BSx+VLzaIQG4ZJ4gkfdEagIaUvfWMi6jVbBw
Subject: Re: [Buildroot] [PATCH 3/3] package/openrc: drop ncurses dependency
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
