Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE6A9606A68D
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 08:55:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=QdII9/UH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=JXp7aN9P
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 89A0860AAA;
	Wed, 23 Dec 2026 08:55:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1OX1hibk3_0q; Wed, 23 Dec 2026 08:55:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BC97460AB0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798016131;
	b=rIm4VISszvtLMXdA+Cg/c+w0Iq7UF7mSu9EdHWHesleRj2rz39v5I6iAA7V/TxR31t31
	 mtPFGLbQk0H3PI6EYuR88N2IR34ytpPH90nRd1Z/S1syRsg6u3bJ8qZWsl/SLjaQx3TeF
	 OABa1LpLOGr5ia3/7uij5BpRKQ9pILNehXEZ1PXTNZo4xS5pPeuGBB5JmPm9O//YfDe9t
	 yH2l+puaeApEMCKJe5jaV8KsL3sGh/BYn9HotwQXIcov6T1det9bPEiTwIKMT5uJHF8B1
	 G5uEt4S29a1jApBWk09XG62GEmLrGyhLiJMc+mXxet/4qFLvAPfW5p2RXUNo1Zz7NnQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798016131;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=ECo58eOQFrwgtBGTQnyJbhU8PqgINgvPwsEy7q3oqJs=;
	b=i0O8AHFhUV77a4A9nowkfJiu1qZ2+G3S1iiTJg8OQmdN53gUZD9BM4jMtEY9hoHdHKKH
	 wrPY99uorAeKLQdEN9szy9CCvFyqrD/Wn0KO+Tmbr/5V8Mahju5eWtpfTJ0iARKg5WVUe
	 Rp3SwWNGGfrvP0xYjFIG3LoHJ0knq0mlPZaYbppAoIgzFrF8JP7zUzJ+JWjtEBi65DqKB
	 M95N2uo5wvRtD94U1O0SUoNWSP0nGxsD/q87yhTTuWLMKBNT9v2JlWvFmmT0coQpl4PVJ
	 HyR8YxZmyES5t2j6SY25vbJfh72oulFhYMoGKS8DSC0wGZS05Vgum9Q8HDU5QHUwDiw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798016131;
	bh=ECo58eOQFrwgtBGTQnyJbhU8PqgINgvPwsEy7q3oqJs=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=QdII9/UHgVeOqGN4BtNFb8JwyPLOKzdrOg0vQFSyPDQFctJ/tyzylCkHgTpswF6Uj
	 zcCkbTq5tVdlnfq51HlUMK6K1+v5otj6soRMD0Yt/vV2MGgOJv+Y+9M2Y///7ufy6i
	 Y4GN+W9/j4Vwgo8mGmSmeGRe6IbdSqPz1/pveEqZQySqM15ny0vMN/6xJHOD4aiv3t
	 uOm7T0ZzZg8YS0LgXDnpmr/cfP39bePxshEZNUgxitOq0fyYT70YCTbS3fOpKpK5K6
	 Gg/e4SFCPLdeUDH0D5HTqpuuBR009m7Oy3BdMBYiLvXowrKAEjd2Se48nEtxAzOkah
	 xjMt7KiAqXrdQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BC97460AB0;
	Wed, 23 Dec 2026 08:55:31 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 7A05122B
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:55:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 6B99F402C3
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:55:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9K5w0ChMwg67 for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 08:55:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 7670D402BE
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.116;
 helo=smtpcmd11116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=JXp7aN9P
Received: from smtpcmd11116.aruba.it (smtpcmd11116.aruba.it [62.149.156.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7670D402BE
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:55:29 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gI88x4WoT6VShgI89xh8HG; Wed, 23 Dec 2026 09:55:29 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798016129; bh=INKifcsPwnS4IjE37oNHOILPEMTku76XoSiKrc9aVqk=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=JXp7aN9PMGPTyFsebPT+8WT5FVlKYPyGvlPMgh4REI3ajy1ygtcpyAdfuAaa5elCt
 eVXrIXlWZRsD8BjBvUlvamDKaGG59pr5IJwXiVZAdwuUqpdUzFXTfmXRJVu4PnqoBv
 zapsy54YE/VfZrvNy3+TAR7Vlkw8bM0OIFo+jDIaSLnvrlTs8SizwJxMe0Y0A0JU2M
 1PaGems+fXdTK4dr2RmgQx0SD8kIcw2R0MkMMoQ6DbBZrHl5WO5LmscpjsEqaEW7kV
 BKLTvboHcAcd7ltJBRMNwTghEJihRqi0JTLLu1qUc86CTGMSJ3tpDSXqLWtHDuY+ty
 Aj7/P1lucdgLA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: bernd@kuhls.net
Cc: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 09:55:28 +0100
Message-ID: <179801602237.3730859.4865677843976334116@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260530182706.1679355-1-bernd@kuhls.net>
References: <20260530182706.1679355-1-bernd@kuhls.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfKTrxydCGVRqP8AMZTLzqI2p4xlz2Yx+rilNpBkrm0xFNHL0fxqn4n6lB9K/wcBweHKdO4JYDAHysWC43VnxGkSUhLjqxYKW8Nl32QGDgnZZakdKdL9e
 C3/asM0TMqcELyo4X6nVugbQ+rre1Km93U68+jL+KztwyAVqCBKHuMxfho7GKUFBbyjI/NgaABz1mk7HxLIH5UOYxcF9btF1vOWZDRpSclE6In0Tf1fNiBn8
 R07a324CdMU5pYS02FmpwA==
Subject: Re: [Buildroot] [PATCH v5 1/1] package/gettext-gnu: bump version to
 1.0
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Bernd,

> +DOVECOT_AUTORECONF_OPTS = --include=$(HOST_DIR)/share/gettext/m4

This hunk no longer applies to master 19df2a53bd. I placed it after
DOVECOT_AUTORECONF = YES locally. Could you rebase this part?

> +GETTEXT_TINY_ARCHIVE_VERSION = 1.0

I built host-gettext-tiny with the new archive and verified that
Makevars.template, insert-header.sed and remove-potcdate.sed were
installed under host/share/gettext/po. I also checked the new
gettext-runtime/intl/COPYING.LIB hash. I did not build Dovecot.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
