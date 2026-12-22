Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD377606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 18:38:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=me9yiYWo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=G5rJh8i9
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A9C5F60AB8;
	Tue, 22 Dec 2026 18:38:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AZItPPAcaBoa; Tue, 22 Dec 2026 18:38:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D4D8560A95
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797964729;
	b=kr6EwXoYSjR7L7vETOC0RJRVoOLAHQW29ZCv/9dST3oIbEcrdjZU4Rgq/OtcJZzek6bN
	 1I96p3xAiijIy6in6RblB0aoV33KUpdGGCC/Ze/VxJVGQWPBxsv5sva4L8skhkB2jKAi2
	 m2zbfh15zQakaGNcXzaHRtgQnqRRfGTbkvm/ZA4CaqEmyakUiTEDEnjF7MhaxoqiDi8UP
	 4RajIfhTOtQKjelVIjrYmpoD7Vap4+xV3HSWtpz72BRWnhfjF6BQMf78VQo4XULIE09B/
	 CZfe/ZKYVrp/4vtCd/ZqzZMaLltXVHuS/SCXALLDocpDImFVMtNLYw3vS0Z9CNjLFXw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797964729;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=lh9SIGbLKgXxIl7JbyPh9j81vpVQY1u1EgIzvaU/A+I=;
	b=sQ5B1RmTEjI43sbUdEummFEXRHI2yMoveDSc7WDxKuQ7yHu+KV0moFGJYvdIs93Hc0B5
	 glvuIYiLchgDWT7vfKl63c/ZCwGp0hMLQxB+k/lj48NJSmobWfCUYB4Hd47e/xFis32rO
	 UHjLWHIG/Tj9TFgdI58Nrg7rJivR8UrEBRZW8DixofxfW6FxD/tuN9DsGPZAqhBiecQbc
	 spAkaTWH750RFU9VYNXojYWMmdNrZCu5Ho/XOfCzxM6DkzOLHiLANr3NqPCnNTVwQYg7p
	 3i11aHop7i85eZHlrz1BwzZS0n40K4H+511b7pGyjujcyKiwqAd8OG6VMo7bm5/NvSQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797964728;
	bh=lh9SIGbLKgXxIl7JbyPh9j81vpVQY1u1EgIzvaU/A+I=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=me9yiYWoaoyjK1MBnX7Z8c+TnCJUUyinuhMRlz2TCgzDiEDj4ERyRkuNZAaJptHpl
	 VMfWTW0jbplI6OSFT94FXHVua/W490XRtgbEsJOhAk76oZ2JgN2PyR7jy9P/KkS+3a
	 wfrtWPZnBZuctVF3QSmZvuvAyx2omP5pMIirHhPOSRIxltzXugQkxAGm4YX3VG22dF
	 n6WX9IpKFF424VXutO6eqDOStRjy3NqddGAqyKxHLfcVkd+Loq0cq6myX9DHGgFKOs
	 6sQ+rOjWd0ZERR3iPWY5e5PwNkwf3kOpC3TrxRWj7rsxC4OOvwt4QSq1OkGLuARM9s
	 4td7rZkIHLuNA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D4D8560A95;
	Tue, 22 Dec 2026 18:38:48 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 9587E35E
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:38:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7A8C540198
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:38:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kz786B3tQ12I for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 18:38:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 85AA840098
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=62.149.156.71
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.71;
 helo=smtpcmd0871.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=G5rJh8i9
Received: from smtpcmd0871.aruba.it (smtpcmd0871.aruba.it [62.149.156.71])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 85AA840098
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:38:46 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g4l3xAVna83fQg4l4xTX80; Tue, 22 Dec 2026 19:38:46 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797964726; bh=by2BVurKP3DLeg/NzfJgU74yfe6RiFDMN/yGfu1+twc=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=G5rJh8i9bnot2StjaRf80efyILu8uJuAC4wyqVWsgttWQ8WrSxwLXZ/fNiot7bwLR
 i29zhiDIsg6zJRUttdsCApOBZqMaFUGf2c2rVhePQ1CZmRcYJbwRNk/aY+hHzuUn6V
 QTzxgqslCbtULY4gB6vmpqyJnFx6ZNftp9xnKP/tv2HBgjP3WU9FLLmGWDxGhMAMq5
 BIDWtARRcIk6tN55sR9bGMyH3CJJCfrTbU50CibhbadNHa4L7FHLzgn8sw6NmrSEJb
 h2e7tZzAdXNemEeeujEWsMSWOra+ROHrHBH7GRpv0mA8yYlVRqMNGIP7hmU72jzYye
 tjRsx4odt6Wsw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: chakrabortyshubham66@gmail.com
Cc: buildroot@buildroot.org
Date: Tue, 22 Dec 2026 19:38:45 +0100
Message-ID: <179796467215.2252777.8062116450549274391@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260223065911.11327-1-chakrabortyshubham66@gmail.com>
References: <20260223065911.11327-1-chakrabortyshubham66@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfD0aAQWrApMrOVe/HKlHD7uhFo9XgoL86TN4k1benlFLFEnr9O7noNfEgBIyAAKB7glJuAbO8r4hi3+NZ7ZXk5TN7Om3DNPKNPa1Zy3hvT2f1VVBT6D9
 dkZYe/IpUY6KBYKqGG7A4/lIeiC1g/D66F1FnGllRGuVMNqF5D7kHsuuWqD2inrl4X8WXggY88/8XMeffR1KIMtUEXozGSFNvbz7Kgy+ZLlrCWP/yihKqwe0
 11ZUOxV88SOYWbAvAsYOPiemxJvIrxGl6iJAEzXgn/8=
Subject: Re: [Buildroot] [PATCH] proot: new package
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

Hi Shubham,

> +	select BR2_PACKAGE_LIBTALLOC

I built PRoot on x86-64 musl and verified /usr/bin/proot was installed.
With BR2_STATIC_LIBS=y, olddefconfig reported an unmet direct dependency
for BR2_PACKAGE_LIBTALLOC. Please propagate depends on !BR2_STATIC_LIBS
and update the toolchain comment.

> +PROOT_UTHASH_VERSION = 2.3.0
> +PROOT_UTHASH_SOURCE = uthash-$(PROOT_UTHASH_VERSION).tar.gz
> +PROOT_UTHASH_SITE = $(call github,troydhanson,uthash,v$(PROOT_UTHASH_VERSION))
> +PROOT_EXTRA_DOWNLOADS = $(PROOT_UTHASH_SITE)/$(PROOT_UTHASH_SOURCE)

The extracted lib/uthash/LICENSE contains a separate BSD-style notice.
Please account for uthash in the license metadata and add its license
file and hash. Please also fold the DEVELOPERS change into your existing
entry on master.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
