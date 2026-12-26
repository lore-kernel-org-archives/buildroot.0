Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6834606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 15:46:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=rSuE1gQN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=FbojpVMW
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 936DA80C9F;
	Sat, 26 Dec 2026 15:46:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id F8Kjg1HQUhRe; Sat, 26 Dec 2026 15:46:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org CB6B680C97
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798299962;
	b=FPLbBU7tVuv+WicC1l090g3vKdxASqPl+6p1dnyEaorj1fvvPb9dwlmEc6ST+tLW4nRb
	 vYbhOqPK//zob/ZZ/LR7ozm/O7Eka4Kvqgx6iJZ0S+VAKjpGYYZ3TVTp/abWTtSatah+E
	 8QSm7WQ7uhtL0Xpzrs/y7Yy/G087CRLO7w9P/k2lpkLAuN2fMD4hm/wb+k055RXC+iGlm
	 Aq1n6Bi71L1uKyvUSmzDKDTo+stTAwlwJPe5S2kbCUVB0Ih5lu9pJSxm1QY8lmWqCr8Ft
	 2ZJxI0rsx1IH5J5nYD6X3nnmX+A86+ZA4lwBFMTTIXiKeeLaP9LTGp3R7FMTNku7LmQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798299962;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=/GpqXOB4juz75f30ImOmP7Pm/DWwozZ02jKTl8FmqVc=;
	b=SrZMPzgRUXnxo5CGRgD4F2T51L3FLViDwND/J8V3b0xBtf4ALH3dhNQe3qyh0i31Rzmk
	 znRjme2bXXPFlqEcNr2kbkheUKugvJK2hmuXmMtQP5SXjRzpzKca0lDTzuG/4joPZd0v2
	 hp1iWsVtNZkgvUG2gCVzVRYG3T8dKJo//znHwnhLNomy1YnnuuonbEG9reKHQt+ufC4a+
	 xStWKpEekLeHpEtV3EgMY4HlTuJqMFIAOCVcAvP3eTig76E/Y9iDGNQLvEK4TZBnffbuf
	 +Wop7b0LbyixjbYlwl/sMMGmIkteaLjcwszxAA2r4bM5bll9FfN44o5E0UBeox1ZBqQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=FbojpVMW;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798299962;
	bh=/GpqXOB4juz75f30ImOmP7Pm/DWwozZ02jKTl8FmqVc=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=rSuE1gQNEyDrDeqzYZucFvs4z48eg2EjnYzW6Co+BiXBvmPYvYuerk55v6B+BDY9V
	 0xQoB7Hf6FyZUJi0MB7ZdyWXaw7wfHK4w4tYxxBbsV4gsvCCrW9zOPh8IvPX25ot/m
	 8jMmLrEbE27p8fA7gKzQlq4uu/nt8lJtA7796WZ99mzuedFJ7l2qe+YdhvfPO/dTs6
	 +B6yROTyE1IuEHgP0xxpvN7+Z+sQPHUyG2svNyRBeU1Y297xbIBcnoxzC+axUi175A
	 u0Fito5aotRypaICgxFFjVK6Zzi4M4tiv+cvCzKzFkKmfAO/ImCiPllTdkgZs9/LSz
	 cHfWoLIYHKH/w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CB6B680C97;
	Sat, 26 Dec 2026 15:46:02 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 7D96822B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:45:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 641E880C7E
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:45:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Bu5Osz1iRJY9 for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 15:45:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 7FE6C8098A
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=FbojpVMW
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7FE6C8098A
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:45:57 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hTxxx8D2Fct6mhTy1xIZyq; Sat, 26 Dec 2026 16:45:57 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798299957; bh=/j2m58G+R3jeKhwUjvIi2nhW9Rj5yYSg00S/UIUYPZU=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=FbojpVMWN83chXhpo2QXPZRtuB8azf99t8I19LsSgn+TfEeb/2+WWR2MS12FxtOFK
 sEZksv4YCvHEBhdSzIgdI7OFs04qC+D7C7WPfjIata7MMl0hhLzVOI4oaQYfvyt+0P
 QDHHQwo5/WIInEn+G1ZWmvGkpFDekpLcMKup3zenRBmzzZ0psUwBLDHxxvSDydDi3q
 4rahBbZ5zvSnSnxx3SBxkc3XCrCZJnWdEHP+aWQN2OpZOofy0w41/GwtSB6kYlD0r2
 7vCBZGGWhoA41ABIanyrH68vGUL9xY6SLuSnhNWo/UrfvHx5BwJSYQ5UflAos30VZ3
 RDSkhbYYOt3QQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: yegorslists@googlemail.com
Cc: buildroot@buildroot.org, christian@aperture.us
In-Reply-To: <20261117200724.3199105-1-yegorslists@googlemail.com>
References: <20261117200724.3199105-1-yegorslists@googlemail.com>
Date: Sat, 26 Dec 2026 16:45:57 +0100
Message-ID: <179829995716.3125045.2774205327625241176@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfJvHt0oOct8UYI/bg/pbhwRjtJV+J7duY7HH0V1cjoTaA8d+q8VtrwTSWErhW2aMMGj00tG3fCk+3ofXxGPqd20ZCAPDRuLa0bl/U6fakDYdJfbzZ+XV
 Hx3Hh/MzqOzgqttyjWrSOt8SqiIj28kbKCXtoda/MjtIyG4reRZS0Ytu47ito65MwOjRLCnyHZ7qWtESp/JgfzKzeto1MA6myqt/tOheooiZhZMifGlvt6DU
 XyR9/upuqahwp8ej9wrMP85mS8qDu7ZjbYk1vL8Gg2YvtiqqhaPUXgQ7TRvbfbE1LV6u8P6iY5NnkFAaOnwH8w==
Subject: Re: [Buildroot] [PATCH] package/go: cgo linking on riscv64 needs
 the lp64d ABI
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yegor,

> +	depends on !BR2_riscv || BR2_RISCV_ABI_LP64D

I compared RISC-V 64-bit configurations with LP64 and LP64D. Both used
to advertise target cgo linking. Only LP64D does now. I tested this
together with the NPTL change and kept the thread model the same for
both runs.

Thanks,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
