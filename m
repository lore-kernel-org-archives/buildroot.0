Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7017606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 22:58:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=TPo2wYeG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=ISjAPjbh
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 84D0D810FF;
	Wed, 23 Dec 2026 22:58:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mY0n4G7ePUA2; Wed, 23 Dec 2026 22:58:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org B6C3581094
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798066708;
	b=ZITRfAXYnnrC8uLtJfFGT+YeJQN+D+XQNYzSA+UwUl5n1Izb8bxkV6vKS20/yuvfQtAb
	 YvUwdQhbcOs4W84wjRpPfQ+15bQ+dF1/sVzXLgMrE+2LKJ7z+nNTV8iAr+/VFNMRX5np/
	 G7crgMoHpu3jU6JZE0RZxfl/voahEyjnKb4V/dfJBGrimiYfnNm7iSm6VuJwMH/H/TXGV
	 ndXsW2LQqkEKkEVttnC58jp+Kw12tC2JtFC+9Ghu/zvwG1eNBNzI5oOBBdSUQh0ZK9sCU
	 lHVm/ONAsitbjAqV46URQHQlxwPiBHf3mLi4YRFkF8uw02jYpbRxyDMuwEGbD6kN9dg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798066708;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=317tdGAZkeM6lsKehARrlJOB6qE0PQAMgDkNInMfN9s=;
	b=juglXP0KaRaMoePqJW80dvkCo9Jdt7miBXvyGa6Y3p4d6rkDJBHQn7E8Fc2EUR/asM54
	 HpoF3fe76fqPd/CHukJml4myGT9lzkQ5eeED/4zvXvHic9Nf3EikDk3BE03spjMBsTd61
	 +3P1WOgvTGa7uiynVlHVCa8/KePhQeBQFaUx8tHYXcGPa+YV90dA5pUFrvpu9YBDB/oq0
	 8ju2I9Zy4YxsDo7UNBc/fX6KNUSZQpfrZvweUjoIt6t8MiN5aHe36OtG6YsfwyQBZqZS3
	 g4zKrqM1RbPNQFY5VCANCMfZ+WldrdtlxIWRCh4kb2z0yb2A4tcTlH6L+pxyoCzhddA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798066708;
	bh=317tdGAZkeM6lsKehARrlJOB6qE0PQAMgDkNInMfN9s=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=TPo2wYeGrkeDye3CZhhAqMTJM2RlHMvMvS6HFrBm4Jbhpf6KdRbb+ha23NFnVjLaF
	 DYAOEkjeNxNb8iGy0rIVQ87seqmy7vy/IdPf430yXvQhcMp/FNEIyIT65J9nB+Ttb+
	 S45tES/KHCgMpUFz1dHc10vBhiiqODl+xx5xNLAsDAt3X0lTCn3JQmvo7J4l+dQql/
	 21M3ko7fR6w96GSEXs3zTvikhAzYuS4l6V+wGdnJk7oxHJ/dyDcVfMokgrK2+peQpM
	 y7bVbyjfV9P/b08CCAAgSkIieGT+7qhx5zW7RsfFFGxrUMqD3e/2N6g56B+rVwVFFd
	 8Ob+ije2JYuYw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B6C3581094;
	Wed, 23 Dec 2026 22:58:28 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id A70542A8
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:58:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A43B540124
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:58:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EF_a0r5HYkEJ for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 22:58:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 8D1364008F
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.161
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.161;
 helo=smtpcmd14161.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=ISjAPjbh
Received: from smtpcmd14161.aruba.it (smtpcmd14161.aruba.it [62.149.156.161])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8D1364008F
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:58:23 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gVHpxShn6FSE1gVHrxPweg; Wed, 23 Dec 2026 23:58:23 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798066703; bh=4SJ1A7EChHC0u1No0lbHFZ3wBhTtawes0eX1WM17Bi0=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=ISjAPjbhMooc94n66Zw7j7bxlly36MA4wg1bBPHTKF7hLfFINTnASGzw1ZbgdYi27
 87hcMB6Odmw9eeegTmEqTWHJNDNe5jvpZVtjmCVUXiQ2Fo05Y0l47+898oI/o3OyBm
 /MLriDBZdZfN6GQq3SLGFnPutfWmjAeANsKya/l/xeyuF+eBj0vR7fPHQUHy8hnQYv
 SZuE4LDqLIcHgsxax7v/3sLGun+1pKD/ekUodJgBp43aMkO8CC8dRvP5Fr8Bi6o16B
 sO5QPBaDgkKmufVYksp2QYLXh+OIbQHPH5KlPVNip4eXc7IpsJyaOsfXXnJD5qtZgl
 /MF+acqYw0Jpw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Vincent =?utf-8?q?Stehl=C3=A9?= <vincent.stehle@arm.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20250411172944.1379043-2-vincent.stehle@arm.com>
References: <20250411172944.1379043-1-vincent.stehle@arm.com>
 <20250411172944.1379043-2-vincent.stehle@arm.com>
Message-ID: <179806670313.962175.4600855660097174191@benettiengineering.com>
Date: Wed, 23 Dec 2026 23:58:23 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfG+w2SvdiOAlCJwHSzzbQFJxqlc7JBxhmM7ZryvXU02QbqO5t4sQAcbHQMMbg0Lwm0qDboH6phXZtPcLRWpuiIgxjZ+oOPqHd1RqsrVk06QutFwylr2X
 auHyjdLmi7voVLvOEYY//GSavnTiUWiIyJDJ8V0Cy+aESQYgMb0g7SMyQcLsDbj5AeYzW6NKWUu+HNEeJ5jh2XtoimDrb9OPJKZ5X9hEumFAAwV2S+ezDLWH
 UGNI8cTQDEvAw3FVwSFdw1qsQZ45zFxrzoUymm4fXEI=
Subject: Re: [Buildroot] [PATCH 1/3] boot/edk2: add custom version option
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

Hi Vincent,

> +	bool "edk2-stable202411"

I rebased this on master with edk2-stable202608 as the default. A custom
tag reached EDK2_VERSION and a dry run of all rejected an empty custom
version. Angelo's v2 already carries the updated default
(https://patchwork.buildroot.org/patch/3852/). I suggest marking this
copy Superseded and continuing on v2.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
