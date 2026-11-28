Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A1B6606A31C
	for <buildroot@archiver.kernel.org>; Sat, 28 Nov 2026 14:54:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=KqJ4OiJZ;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=m.gmane-mx.org header.i=@m.gmane-mx.org header.a=rsa-sha256 header.s=ciao2026 header.b=WjDGUmdM
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 422DC60616;
	Sat, 28 Nov 2026 14:54:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8Bu2zP6Q55BD; Sat, 28 Nov 2026 14:54:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E3A2260628
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795877652;
	b=WCdBoJxWvGdMS81Sa2Wq4fkA5/4/NMUqh+dmSRO+QHM9qJ9w0cLCePDM/5UMdJZ6GKYK
	 mC45uvrxs6P8dDp++hIjWrolpXshE7jx4yLWiHv7XhpqBoK2G0UUpUl6g/IZzwe1y+ow9
	 5h3N6oZp3osxA7xylVEV50L11zkryCt2FawOMtYxlmAaCMeheY7NFmvwZYhYeSd0e1lXe
	 oghFi4K9j5Nh7zV2M9zcs15DmUhkUhBYTd9pDfgp4s+0WfrcpzDCe1K3jcqaH6JAt+OgO
	 Rf+tEX4QvsagypmnbLbzUAwFDLslfYJJzosD7xNOIEzPuVeshJDQO+QMvZPdpBHbElA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795877652;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:X-Injected-Via-Gmane:To:From:Date:Message-ID:
	 References:MIME-Version:User-Agent:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=AMPhds8RaU0q5TWmxk4I6Pbsz5BhOaSdlcLhczYBobk=;
	b=KneE/fhJg8EIoX0u6UAxhLfxTwIkjudBY6QS+FEQXZouDz1kGKser3X2IfSJE2fX0CZE
	 pmKSAqn0hsN13ATi5ysyB33qQh7QpsuH68ibfZbeiO4Kr9GXduzUW1lLGA22DDm5wjbRA
	 JYpT+w1lGKvEng/ucDabK1Jf4J3F4MvH8j++NMsdocg4n74F7l/s+0Jxnov1u6LEArxOd
	 aUeokubO7dOhwUKdxtpaIiCaVHPvUBbFqAKSAnzj+268KE6j+R1LxRmLxUIR4AZ0gnESS
	 nc7KiVaejHLKD/97gkmFPsZmZgRCGtGl2gDiSCNDG6TmaykHGRO0lDJcrlFfdVCJd1Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1795877652;
	bh=AMPhds8RaU0q5TWmxk4I6Pbsz5BhOaSdlcLhczYBobk=;
	h=To:From:Date:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From;
	b=KqJ4OiJZedEc03+htYJn6QtyJjs/jLypdFSLu90DBHmOm0RE48KSy37p/jxV8y99Z
	 OwGE5Jf6KlEyYIs58j7bKYoQCioPwR0eC4laLMRXNrcyOQEOrXAEzNA5EMnlfqzlyG
	 M+nsQHPLXhb+xACw0gCfqP9ddit59LT9Je8tdSlwXRuEXtf2Ed2+ab4M3gEI8fKCE/
	 XYYwT33JSR0ZpbkxoJJFt88yUk3tLQ5LAr0goRR9UxpB1Y8qfpLZ/PLIDEiE3O3y70
	 pg+txUF27A6co8sfkAusryc+DxqvJZhOXkx1VpnsEZwo9EMxANQZkL0o0EYWtnuuv/
	 FC82p4WUGYzdA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E3A2260628;
	Sat, 28 Nov 2026 14:54:11 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 155983D9
 for <buildroot@buildroot.org>; Sat, 28 Nov 2026 14:54:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 06D24400A7
 for <buildroot@buildroot.org>; Sat, 28 Nov 2026 14:54:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id scPlTJZQ4ZiN for <buildroot@buildroot.org>;
 Sat, 28 Nov 2026 14:54:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 9E5924005D
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=49.12.148.96
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=49.12.148.96;
 helo=ciao.gmane.io; envelope-from=gclub-buildroot@m.gmane-mx.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=m.gmane-mx.org header.i=@m.gmane-mx.org
 header.a=rsa-sha256 header.s=ciao2026 header.b=WjDGUmdM
Received: from ciao.gmane.io (ciao.gmane.io [49.12.148.96])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 9E5924005D
 for <buildroot@uclibc.org>; Sat, 28 Nov 2026 14:54:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=m.gmane-mx.org; s=ciao2026; h=Content-Transfer-Encoding:Content-Type:
 MIME-Version:References:Message-ID:Date:Subject:From:To:Sender:Reply-To:Cc:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Id:List-Help:
 List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=sET5ZWIPUhrL5J01WmN7QaeZxJdvnjlagYI7Pk6cS+c=; b=WjDGUmdMLXBKmMyFu1bvoWn//N
 UkWqpCZncqmbkiQ1Rlk5ZjsriD8DEImWtWqYKn7mhv+L8yOlK7eqJ4AstnGrAI7vODRRzLNSpw4PT
 gtfKhGUomiBXUvppDfyY97/OM4Fz00NeWfQye7l2i7JrUvw87KWobFKtFZXJtE6E9One/DaqxmJUt
 dUEH05syVqkMzcac4GaZJjmVhl4075tLpmyphTJZTd/ytsXHA2tRWjZdmt0n1EGv1ktuznSGVmz4J
 d2yG65OEYErTLFU+KTpMB50pfAawHooIdNJbnYA+3St6X0j14UAGRzrLOeEmHJ66/ipMV7FFt2QI6
 dLL4BxRg==;
Received: from list by ciao.gmane.io with local (Exim 4.98.2)
 (envelope-from <gclub-buildroot@m.gmane-mx.org>)
 id 1xXJoU-00000005E25-13Ci for buildroot@uclibc.org;
 Sat, 28 Nov 2026 15:54:06 +0100
X-Injected-Via-Gmane: http://gmane.org/
To: buildroot@uclibc.org
From: Bernd Kuhls <bernd@kuhls.net>
Date: Sat, 28 Nov 2026 15:53:31 +0100
Message-ID: <pan$7deee$5e5d0e57$63f89e73$cf213bba@ID-313208.user.individual.net>
References: <20260927104301.1801638-1-bernd@kuhls.net>
 <20260927104301.1801638-46-bernd@kuhls.net>
 <arpROa1r-gyG-ub3__24243.9722803951$1790595456$gmane$org@windsurf>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Pan/0.162 (Pokrosvk)
Subject: Re: [Buildroot] [PATCH v6 45/82] package/gloox: Fix build with
 OpenSSL 4.0.0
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am Mon, 28 Sep 2026 13:37:02 +0200 schrieb Thomas Petazzoni via buildroot:

> I've applied to master, but I agree with you that upstream seems to be
> dead, I couldn't (easily) find a Git repo for this project. Since it has
> no reverse dependency in Buildroot, I suggest we drop this package.

Hi Thomas,

sent patch to remove the package:
https://patchwork.buildroot.org/project/buildroot/patch/
20261128144937.1453630-1-bernd@kuhls.net/

Regards, Bernd

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
