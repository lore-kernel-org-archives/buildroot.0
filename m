Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9103A606A31A
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 17:50:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=T2127eAO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=H/6p4dOP
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6195C60B38;
	Thu, 10 Dec 2026 17:50:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pibG18-7tSNK; Thu, 10 Dec 2026 17:50:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7B35560B27
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796925032;
	b=ba8wpn0KpZEojTj/ZZDYibGI5U34MUid7HkNZ7T27MECxqitoBUx6GA3FIz2yE8oAGnb
	 SBORDx0UOPeYZx6dgHMPnZUJ5daMjW6D8m9oaQKhX9dK29N/w3I93ZNzeZbLVjWnapnDZ
	 HSssf4MxU4Y7L5ARrp/DwU9izEpnbJu5jx3FctD8FVNku9z85dZHMMTc4afQ8uZXwUR9y
	 rKBxPnnYKLdhk+RmTs+4cuozPUuzm3NJmfUydjTIQD+sflISmMVQmU3ZOIQ33EzitrLF6
	 8/mSqyUzu7Yk8gxeX2+0EUx39m+nT3pEwRjMemFEEyqU6+15xvIcMCSNofzgq86F0OA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796925032;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=I+sNKVyrg+vPfgaUNjZsqrbtgU5BrGIyHGdccPwiXsE=;
	b=AMEUyeG6BWYs0TYcY/yTdZ8H+hK1jLde0t6AvzUv1oeBcp67bCRc396mEYJhRvXi2+56
	 Y9oFIjX8EWaRPseyv/qZyXEEDxuv/YgkeUcYXSIKdguIGAYy5bg/6LGq9EWLdhwVjTXno
	 673ly9Cg03CrwfiKbhMy2rLsbRMTPSsVCPUo5XFVt3fRNbKHwRhHaduNxOS4fpqkyOweY
	 3YfIb8p2qTJcmBOwJJwbNYz9DAhigO7/tiooXd68CdmVloX6eeI9VscuJz0WT6kb6YaTz
	 4pbLwVMRbND0arnZUHxOtWy7aAigRYHgmRsaxZ7CIps7dGSo8il5U4KY59RbfxvL+5Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b="H/6p4dOP";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796925032;
	bh=I+sNKVyrg+vPfgaUNjZsqrbtgU5BrGIyHGdccPwiXsE=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=T2127eAOp7uBakVSgp8KVkG/wokc1L0EwtAvwdiD/KFX2RfXOHATm7NvuBKCORSJS
	 iUIWwDN4JlxXXu0GC7qqh10m+vyjiIr8ZrlXxzz8mJvorJcdTpLlC9quaTtTxOlFNh
	 K2trKCAx5Jxc3ltjEHWVoDM4e85TXUXHpfjW88u3+bCkzTfkm1uZMogCRT2MSHHab4
	 9H5X2rqJpqeGng0rh5BA3ouf19l2y9sU3RLC+T5ddC8SnCtRxT3jTVEzTUmuhtGM+H
	 IsAF51NQ/SrVYmUbXYqEN7Ku5OqyNIg8Size5xoHcDUkHNFcZwzNSiylUvtSfKQ8Qq
	 E64OUW9x8TxGA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7B35560B27;
	Thu, 10 Dec 2026 17:50:32 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 5017F372
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 17:50:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3615160B27
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 17:50:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id J0L_zzBS9tfU for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 17:50:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3381060B20
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.132
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.132;
 helo=smtpdh18-1.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=H/6p4dOP
Received: from smtpdh18-1.aruba.it (smtpdh18-1.aruba.it [62.149.155.132])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 3381060B20
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 17:50:29 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id biHixCIx8FYYXbiHjx5QCe; Thu, 10 Dec 2026 18:50:27 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796925027; bh=SiRCtaRo0l1RMSQN/sMVmKb5JyIpqLuaN4FVKsq3nEU=;
 h=From:To:Subject:Date:MIME-Version;
 b=H/6p4dOPHGLBNASGH/Vqws/xuh+dbs/tW4x3v/0HRBwLEUwm0ybeFv9r7KThc+1uc
 3AbXR5bmh+dTI485RVBVpeacmiMp4uc6kQUIfSM7SEVHeKVImjatEnp+8WcNMm7698
 4IN3rcwV1EYrWB4uJz2ZS0Nunre6l28BS4/7fjr7oIJd17oap/MoLD4kdkvIqZ8MM1
 X8KJrRyNrepGEjci0lyQflOBz747e44IzrlHhpJl27zKlcj+kNcQuxDSRpSbWI6L+B
 x44BOhHpEgYoSgaGG8Xj7GYpVRn3eCpmJgNc52IBac2hZOs2cJT/3uMVg6an9oJFDT
 iTvctcjrN58iw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: "Jeremy J. Peper" <jeremy@jeremypeper.com>
Cc: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 18:50:26 +0100
Message-ID: <20261210175026.849369-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20250106042753.1562163-1-jeremy@jeremypeper.com>
References: <20250106042753.1562163-1-jeremy@jeremypeper.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfOKzjGKBRgpFFiSsqHPpe+0lfK16EhZbr9h72xROuck2iGa+lUuhgf7lB2Gl4CNw067ajbMEmzcEyII/AcIa2AutuwcNSb9fOQp/TQgdN8TxLVtJRBHd
 ZuKtqU4SLcSLkzPVFvSP7ZbWwHhCqTe8R3ubcQ8P2YndKCHTzpXSdkAYCjoAa7v7XwXPuwFeBwNq0TZab9Jd5NH5gNUjdft7TPod+/yAZPu1g7WSgw6nUgru
 3SHbGt1A3XkuzXxmQNYwWzmZ2U3Qcsqe0IOHrlifHtY=
Subject: Re: [Buildroot] [PATCH] package/mdadm: install generate systemd
 service files when systemd configured as the init system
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

Hi Jeremy,

On 06/01/25, Jeremy J. Peper wrote:
> call mdadm's install-systemd target via MDADM_INSTALL_INIT_SYSTEMD. This installs the service files timers etc needed for mdmonitor and other standard mdadm functions to work on systems using systemd.

Please wrap the commit log at ~72 columns, and the subject reads a bit
odd ("install generate"). Maybe:

  package/mdadm: install systemd units

Also the patch's From: header shows "<1000001101000>" as the author
e-mail, so git am would record a broken author. Please check your
git send-email setup.

> +define MDADM_INSTALL_INIT_SYSTEMD
> +	$(TARGET_MAKE_ENV) $(MAKE) -C $(@D) DESTDIR=$(TARGET_DIR) install-systemd
> +endef

I've build-tested it on current master (mdadm 4.6) in the Buildroot CI
docker image, x86_64 glibc with systemd. It builds, and the units end
up in /usr/lib/systemd/system (the Makefile default is
/lib/systemd/system, which works through the merged-usr symlink), with
ExecStart=/sbin/mdadm resolving correctly. Passing
SYSTEMD_DIR=/usr/lib/systemd/system explicitly would still be cleaner,
since that's where Buildroot installs units.

install-systemd also installs misc/mdcheck to /usr/share/mdadm. It is a
"#!/bin/bash" script, used by mdcheck_start.service and
mdcheck_continue.service (and their timers), and nothing makes sure
bash is there. In my build there is no bash in the target, but mdcheck
and those units are installed, so they would fail at runtime. Either
install mdcheck and its units only when BR2_PACKAGE_BASH is enabled, or
select bash, or at least mention it in the commit log.

Best regards,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
