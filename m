Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52D32606A33C
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 08:55:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=DBKmDUvc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=WkHveC8T
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2EEA040B27;
	Wed, 23 Dec 2026 08:55:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fqe3crCU17z7; Wed, 23 Dec 2026 08:55:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 519FE40AFE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798016155;
	b=hLgoQt/ni4Ja0WQC6q9rpgTCaC7d+ZR1aBFlfpEBgtvFbGoAbdNQq2hxpwoPRSArwT69
	 cYYt7VbcpxBR1LmNjUOTHNNcT7dWv73rJwF50Ys64XrT2AHF7y20w3YINEoKzdEspXqan
	 5fz45xZiriIHugfUEDYIqGMjK/y3SggzaHZ8FPhSm9nIEWjiUw4aVtCLQ94saFOdt+fic
	 N/7MUgqQuBP03Z17ik+dwvUJl/uw9gA2x2gj9LyM2YDvwXit5kmtHp6RijTffC6SQqo7R
	 HQj6qvMJr0OxFQIQd/wh4F8KkTmMXNCcXx9g9nkiJZGxqVTDaWPLjbPiYNGOUDnfdxA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798016155;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=EcFaIVpQTU9z5ovW55VCKQkrAsOL6rPjRYjKHhk35Gk=;
	b=PgAKijuz1UbZOzdHf9Apq2it9NpARJK3C2SOBdhRHe1oc8jYpUFAAPfpD63ttkj7X6QQ
	 a6gZjkL1dQqqFCq1U5XpNsFT3RhAPbcUDNiHVHBEeLk58iB8sGsCnLQTFIHOX1rF3fOfY
	 lwA+Lkk2tlkbqK0x4y0XZQobTYd3pjuIdV5gWv88I5VZyW7bnFQ4lF8l5XNcktXqGNcsl
	 1GdAuBbokenoPRSJpFzNywNRk95nUG9tJ40jQGVqZYq/6SbV0mZsWkxfEKxafV+3bf9PJ
	 QaI0VlBZ0J6TLh+fN7yEMH+YtW7JpvfH8tMJK5OhSH1KNGn5Q7OrgUuw7x5wjExYG8g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798016155;
	bh=EcFaIVpQTU9z5ovW55VCKQkrAsOL6rPjRYjKHhk35Gk=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=DBKmDUvcM1+DB8lz1iNFWMPVG12x6Y2zu9lboD3MYL48+5x4rhNLI69NlkVK9U5mj
	 V46Zzx0ci7w7SIHGXBMLxg9T/3WCck5dAqyeoOu6BILypwTEUDZ0sNptCUuMce+r+Y
	 oYMDXO+5PrLA6HwKO0khhS02Mzk0cMcblsBeRoQjt4WYplYoGMDPSnZ+bGsyhVKvHL
	 VI1gnIvB7QbpFoX/WE+FNCMvtudyQX0FFdi3+IrCB+5TOv/sfnYcltJVn/oltOff92
	 2VHhDYBaUyGRC3jWWD7Y3dNVhoQYwFlE9EvnMM5jkGPtOH8kMIcfm10F9dzWUfCd1Y
	 8uMWkqrFb55QA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 519FE40AFE;
	Wed, 23 Dec 2026 08:55:55 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 8139822B
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:55:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 67539402C3
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:55:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HLsbkXAjzBGs for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 08:55:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 5EE3A402BE
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.116;
 helo=smtpcmd11116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=WkHveC8T
Received: from smtpcmd11116.aruba.it (smtpcmd11116.aruba.it [62.149.156.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5EE3A402BE
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:55:53 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gI8Wx4X2h6VShgI8Wxh8Pv; Wed, 23 Dec 2026 09:55:53 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798016153; bh=x0v3dkplx73XxbnGZWchwQdtbdhJQ0Km04zdRc9a7lU=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=WkHveC8ThQWXuYtEyBDB9Xb87pH6nsJWqaWXSdvZqcw4nAOeA4DPzuLDJGSRIgwR3
 2/y4ezXyaEgmYbXj7CgI/nbFj0a7GRJajG1rpwK/SGfA+gFEo5nhRChjosLXuufXUO
 Q3VHCF1cqyYthE+APUPgr9V0RQNuyTp+49wK8MGn0Y2s6spFW04PWAm29qeun/lHuV
 UA6ZvYfYz4OUy+taEOrtkJnmlf3rzNOdENQRCJU5kTwjOvg2yiz+HsOmrixaYSyhdM
 gfvKj9+tpDJLWw5RnILN9kiVdymmy+l6t8sA2OiqJa3+zUCQ719j3rWyKM9Uid1zzG
 TqhqLTv03/ruw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: jeanmichel.hautbois@yoseli.org
Cc: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 09:55:52 +0100
Message-ID: <179801602264.3730859.15738935815249439811@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260604051213.317097-1-jeanmichel.hautbois@yoseli.org>
References: <20260604051213.317097-1-jeanmichel.hautbois@yoseli.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfPBgqJP3VZULQxPaNybQunW8dtEYh77xcsoGMzFE6AXEhcs03bHZW4sJbrrDWOwXXIgkvVKdf6RUX71jFx56X5zBUgOWFMg0tY5kcmdOg9YMhMsmoG0z
 VHfHm1Mp15aio8I2OFFBf7uR/p0GlmhasgaDQ55ybaJHQT19UKDok4gF40rzHe2WyNNcNkmpYSE56z4fxVCwbFhTSNAHdzffIZiDFhCNtf4pg/mkVVAcI4rw
 Nobo6KTMk8+G5bJ2fMKbzyffEz2CTsZrVbdithnwYv8=
Subject: Re: [Buildroot] [PATCH] package/mawk: provide the awk symlink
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jean-Michel,

> +	test -e $(TARGET_DIR)/usr/bin/awk || ln -sf gawk $(TARGET_DIR)/usr/bin/awk

I built mawk and gawk together on x86-64 musl and checked the target
directory. Both binaries were installed and /usr/bin/awk still pointed
to mawk after gawk was installed.

> +	$(if $(BR2_PACKAGE_MAWK),mawk) \

The explicit dependency here also makes the intended installation order
clear for BusyBox. My test covered the two standalone awk packages.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
