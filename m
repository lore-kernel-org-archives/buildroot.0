Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50B4D606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 13:31:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=kdvK45MJ;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=kMwb915o
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id EDE0F80847;
	Tue, 29 Dec 2026 13:31:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ic9Ria3KdAbo; Tue, 29 Dec 2026 13:31:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org BBF548029C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798551099;
	b=S5y6EWpg9dtgKcU6JtO72nxQzhIcBflrmwWWb97NIM+zdmttSVCJ3TJ2EYcT+R6i8Hml
	 KX5kvsOU++0aQ/sJz3T8EmiBpw7mmg7SjJvz/gXO/yVHRWMdwjqY66OxOc/Row0aAqpFw
	 wKqfZur0fa2KWsaAZgDmoiTzTvyrt3WDafdLzszTbppUJGPcjovKQ++SMxSiJWyAc/0W5
	 rb3sSMy71qVs/vtrt6AGtbbQDyas60LSCbY9ObcNfPC56lhYYWKLiHZWJyuBZnFLJoydq
	 xzeWetICUbnw98wgTYVSrAyd4O0duZhDwhlxCz4djF2FAH0AYR2M19y9Sw+Sad5tPUw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798551099;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:Date:Message-ID:To:Cc:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=SOe0s4wiSc03ll0SBoy46KGUvECg47/MjYIWkIfJxzY=;
	b=O5iVLr9DoOjKi4AIZ1GMXxFFsCzN3sF30pDaqRImctWC2lrySrivYtfSvjnJY0EPZXgt
	 Tch+/WdM8doekXtlTlth3tpFayVLA8u8XkLvi0YuN3qd1sKPvY4ZoCxt+bGQyPEBqKaYU
	 HjKtClNo4W4DWgAbhKYNWuvUE3t+vi4vEXV/iTfYwsNdfle/gT3hGFv9UmjfsZpe3d4vb
	 QjmUzZtDe1+vcgaQ2K4QuWXfsqhH/m7m1CfYbdGzi9CxQvjR9/TLhIOKwz20qXjGC1PNF
	 28gqlOn7uULqLVacxE1DE9PTqudbIcFgBAWBPNxfnVuj78aCvhTPjwMda+AFdu4WHhg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798551099;
	bh=SOe0s4wiSc03ll0SBoy46KGUvECg47/MjYIWkIfJxzY=;
	h=From:Date:To:Cc:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=kdvK45MJjvJua2sY4l5ux9Z/AtulowQFkghTpbx7a3Fk/AzqTvBGesrV6Hfj+P6Mk
	 J2ZVD7XaqeaLIxFlym2JCPYQZWa+R8Vi6Qo5gK0kvPlg2XzMiKsk6nuxggJp8J3nXC
	 Nmmnl4kxj5F9p94wbNeLZeoe+nKqpkB7G5jfuLjxKjPb0ZM7nyY7m2sGH8luN8LtZ4
	 xDNO3wBMNm99WyCPjELWKKUEh7GrcvhDlwLMQZnl8g/1altjI/JnU4eS9Zi5CtO+Io
	 4o/6NJ95QBFn0yRkIlwIYNHlGd4MHeFvFndJywIKJkjZYN+YqHSx/lkJlLhBNPnKuk
	 aKEfs1xpJOshg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BBF548029C;
	Tue, 29 Dec 2026 13:31:39 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 208FC2A8
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 13:31:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1E1C24006F
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 13:31:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4KyyArSVNpFk for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 13:31:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org CF7264007C
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=kMwb915o
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp2.osuosl.org (Postfix) with ESMTPS id CF7264007C
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 13:31:34 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id iXIaxQlgZkTaPiXIaxhZik; Tue, 29 Dec 2026 14:31:32 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798551092; bh=bS0fByqSf7pud3pQ2KCQIVrut9y3qEa4y5JL0i/UJ+I=;
 h=From:Date:To:Subject:MIME-Version:Content-Type;
 b=kMwb915o5jvDIcc1e0vxOWMTyZUvONZzruD3t+OJI1V3aGyNShlCF4O2cI9z16Mim
 xFJ9pOKZ+JovJY5e3HqOCtbFCmnL/Kdnid/y08iZZtGglPhTs4n2nc38EHf1B9lkEO
 X9KfROoWsX5X9/6OIfTE8Is4ZaRWuV3JYk+aQoWe/c984tFRdfkcN2zgbQr6YrYTQ7
 0ZsTFpJbonMVtmMQ70Jm1XX72jaXnLw/20z/cjggMJE/UNBsKKypywQH/yE+ReBtJn
 xykZIIZ9yaYueg51yWx4CUAAw40mrN+/NqKwCynRBHACmZJ4zrRB0fdyK0jY0ebk5d
 ok2K0/8d7vQEA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Tue, 29 Dec 2026 14:31:31 +0100
Message-ID: <179855109196.1207223.16910124596499557528@benettiengineering.com>
To: nvd@nist.gov
Cc: buildroot@buildroot.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfNc5X9Io2TtoVVbJJI4nULEtBCHkJiY077bDiGjH5tDp+IrtEZ1iLE9STByejqef7/+/wJzHot/Xx0gvXWHoYNBF95xqP8I3wR0tg8yftG6ZlF1ehEqT
 1qohixXd4+MHvFre9Z/KqKTUpIRCNa45iRt7eyt1+xiH56mQ0BT74A+kaeXvg1x+8fgvk+oTfHTdznAvD4/Xyk7d2lMXmthtd46aFvoT29dIFbPDcVJ6juYm
 +TbHqw6rhDGzMeNK4U+VlOVBZUk+xu4hcvQheaQbN7Y=
Subject: [Buildroot] CVE-2026-13595 version range fix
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

The NVD database entry for CVE-2026-13595 marks all versions of
util-linux up to (excluding) 2.42.2 as affected:

  cpe:2.3:a:kernel:util-linux:*:*:*:*:*:*:*:*
  up to (excluding) 2.42.2

However, the issue has also been fixed in the 2.41 stable branch, in
util-linux 2.41.5, by this commit:

https://github.com/util-linux/util-linux/commit/132d9c8aa15a8efd0a23d8ca7ed8b98f365e84fa

It has the same subject as the master commit already referenced in your
entry (c0186f14fbdb02f64c8e0ba701ce727ea764ff4c). The 2.41.5 release
notes list the fix under "Security fixes":

https://www.kernel.org/pub/linux/utils/util-linux/v2.41/v2.41.5-ReleaseNotes

So util-linux 2.41.5 and 2.41.6 are not affected, while 2.42 and 2.42.1
are.

Would it be possible to update the CVE entry with these two ranges?

  - up to (excluding) 2.41.5
  - from (including) 2.42 up to (excluding) 2.42.2

Thanks in advance!

Best regards
-- 
Giulio Benetti
Benetti Engineering
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
