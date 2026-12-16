Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 873B8606A31D
	for <buildroot@archiver.kernel.org>; Wed, 16 Dec 2026 04:34:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=n0zKlyvd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ymU1RXvK
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 506C960DE0;
	Wed, 16 Dec 2026 04:34:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id R15uxIsBtvdo; Wed, 16 Dec 2026 04:34:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 610AE60DE4
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797395669;
	b=Ml7aQs5qMtYLj6JYhT+PZPCn45OfjcHxkslr+8DnQrNgiLgwYZJqpNxXPRKeBa3DPDfV
	 oOWe/YW9qwOsMzP1fuk6CeuqHB3zACQ2n7Q5xXksSuecbqi6bW+f70+hmz4Fdl/JNqh7w
	 kA/0dxYkT0BC8Dh0MCp4WBL1t/MTCUtdwpO+S55Pt8q3OhsAYsGwHwaNWDzHBFsl5tBRe
	 52+1HI1ujQSnQ8B84la58EfRw/qE2Ba/Afj2zdUhCvBFFQwM6taZU702l60bGi3x8pvQK
	 k2zJYjtn9h5O9SuDlovipq73Pt+NN86J56bz3a0/U1f4O9aL+D2FlZcOXD53FSPAbdw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797395669;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Message-ID:MIME-Version:To:From:Date:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Mk5w6pc9owTDe6Orlz/DaIZOzs5Ay8q3MlSD4nfY7qA=;
	b=Jn/V8k2GXp0XVdISD4Vl/BRp9OdIHpAH5reCPo/iE7/w5zeoVjZ2VBPAvNlU5Uo+Xkhh
	 Bdjo+p1YoJ1VW1gQqoFyRLSazz/uel7dwK11LlLhfEd42PD7vlN7SsPxusEaI7HH4yHNm
	 YLpUqdRyYqC2bpY4y1wlpXEJzSrenZuESGPKWjV854f1b0vMNql7t3+71/estcPVsFirR
	 YACHZLkV9TVf0D90i2YeWpUE5K03ubJRST+3Xu449lrE3TTVD+Ib4azY4ddG8jI2iRknd
	 qx1IhrhvRw8PcPQY7xHef3PbHfBIGIHpJpoYAdjIBPxL5gu+v45LgjquMdKve9RraMg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797395669;
	bh=Mk5w6pc9owTDe6Orlz/DaIZOzs5Ay8q3MlSD4nfY7qA=;
	h=To:From:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=n0zKlyvdCXn5NxsWp+h9KOcAkMQoPfof2YdNp5LC4NO3oETLGF260HjE/+wHV59Uo
	 sdMqScwq389AudInfw4f/3QfQlooKnbbRQVW0J1WWpFis2QATz1Z92v0bfajK9xQ+B
	 dtWxBkOxboywHvNVlxDfRcJF4nprHyIIwMdO44PLX0o4twrwsSY81r6S5AeAN+Nv1b
	 Tu20Q1ZgXmfvLtCgIb94WTifEdStia5VXcA+6tYuKZZOs7C/wcqSCEt8Utr6RyMXQH
	 MVjVi7MN5nvHHpYPuEpJ3Fe2WeVMIV2R+a0XvZvrXl9d8ZsiNtBp1i4CGk3ZtnBbcK
	 3Pm5nbCU8QuBQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 610AE60DE4;
	Wed, 16 Dec 2026 04:34:29 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 0B020D7
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 04:34:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E3E5440677
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 04:34:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ginI706HxcXU for <buildroot@buildroot.org>;
 Wed, 16 Dec 2026 04:34:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org B602940634
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42e; helo=mail-wr1-x42e.google.com;
 envelope-from=buildroot.notifications@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=ymU1RXvK
Received: from mail-wr1-x42e.google.com (mail-wr1-x42e.google.com
 [IPv6:2a00:1450:4864:20::42e])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B602940634
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 04:34:25 +0000 (UTC)
Received: by mail-wr1-x42e.google.com with SMTP id
 ffacd0b85a97d-4a68190a2a7so1224305f8f.1
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 20:34:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797395663; x=1798000463; darn=buildroot.org;
 h=date:from:to:subject:content-transfer-encoding:mime-version
 :content-type:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=ACuXjG12s6T+X34UDiv24lgnPF1urOiqdar1rL6qkso=;
 b=ymU1RXvK8PCJ/l5g854XkXikpt49rBPh9b3FXtH7u4SdLPYhpd22SKUigz69cZIPU7
 sSHI88FDbVHlzrOkdouU/fabVMPDAejt8PWJNzu3Kabo06soF/9yPyaz2S58J6O3pid/
 JhmLBs3/tI8l1zddn6Ti1/83SK5mhSaop7FiwhRwAfH0ZcsQLQacrwNCbaja7mZ4t8i+
 Jog0Q6HSK2RaWqxjjakPZYM3rvSt6LHtLk9hmECM4dpesJJ1r5CiwnXV2yCxZrwibKDD
 3Ut25TF/3Hw0tRGdJdMXLMwibfokAleb8yuZENonrZdIBeRp/ytLyMbaZXihzlrhvgxm
 VhWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797395663; x=1798000463;
 h=date:from:to:subject:content-transfer-encoding:mime-version
 :content-type:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=ACuXjG12s6T+X34UDiv24lgnPF1urOiqdar1rL6qkso=;
 b=VFYCurzr3BhKypHh/UMfXDTSr4pfF9PWYgDZtnI3+7zxhfUywU10QJcHQ0kfl1Rw97
 TqjrK5huq4VN1U8faXFONDSfwQUsWY8nDveHDA7drcP9HqoCprRv2dt9oil7AMiFtVY4
 FEjAlBZate0JNiQWRLW0BsyUxvTtfCJoDQbgYLgrR200P0VmY2rS7l5mvgardYpF5TPa
 JcRjVGEmfCYbq/XfCnA0/sGKfuttzlgji4bnPrvxdiarT9yOFugZgS3j/QDjohM/qMIZ
 borkrlnAD6QORClIy5AMj94k6C2Hq1ccxSml+wMq7mwKtjlckVYon71LBeOy5WNbTboq
 933g==
X-Gm-Message-State: AB4q+uEqvWBq4RRFrXRFZjwwDM54pT64G4jcZNCZmoGXqvNWMpbQ2+4H
 zl5kr3BnVG+X7HiaqEBckupNI933U0EBhbnKG+sXPi1IVYDGd6a91z4EkiDabtNA
X-Gm-Gg: AZFdTZfW96V96Wt30vaNRLDGbWkWWYqRveZhZGRD8pddXx7JFFCSv++Rsgr/ojPBC6W
 9bP0dtTIIw8CW+xg0iJjjVy2IWDQgWON/mbzTJI0et+PZ2UyCNj1kRbPBbw4nfrH3MxKcvoxPqF
 9c2DeMZ9QdOX52DkAq4xd1dMKZBwtwdCCXLA/Deidsefak/ClUd0Xdr79nyvv1fRyml0mgnRoBN
 MBv/0/LF6M9EjC5wVkJ2cp/DVtcAcmLb5wDo/oxf5A5uIHnkCbkrXn1M42XDawAy8xEQ2yjfpTg
 p2Cif1OSFRgz0vQRyTdJYs+etxP1xda/d+a5FGtntv1P0jwW1jvIoaLqVSQX8dRWHNV2nA5dzMs
 /cubSS1JWaEt8haw0u+6QrvGrRbEvi/rE0W0zPTLNa3LGrHjK9lGM6TfMVrYB6Mg3Klkhj3NVK1
 hPTynLhJgFBICu+9o+qf4uuKfxegQlgIoggPeZnLBLOFCDiMMYOw2gEqHuZDYRdeEKAAsIoL7Kg
 2sSz89J95kyi4DVZLaqoaxx5EJNRoTDADN/uMdKmG2jNioqMVkv1iOEWpqtBYFQ6i8eleCSir1I
 u7bfBgR6QP3nVV2JHaou17CgIeHKqKsPNTHsqHlsHwSoUx49d2MDtw==
X-Received: by 2002:a05:6000:388:b0:4ea:2b86:794 with SMTP id
 ffacd0b85a97d-4ea7fc2ccbemr1586479f8f.53.1797395663261; 
 Tue, 15 Dec 2026 20:34:23 -0800 (PST)
Received: from [138.201.205.61] ([2a01:4f8:173:1526::2])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5b89e616sm3327551f8f.14.2026.12.15.20.34.22
 for <buildroot@buildroot.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 20:34:22 -0800 (PST)
Message-ID: <6b2214ce.4a7f1667.2f70e8.bfa7@mx.google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
To: buildroot@buildroot.org
From: Buildroot Notifications <buildroot.notifications@gmail.com>
Date: Wed, 16 Dec 2026 04:34:22 -0000
Subject: [Buildroot] [autobuild.buildroot.org] Daily results for 2026-12-15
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
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

Autobuild statistics for 2026-12-15
===================================

      branch |  OK | NOK | TIM | TOT |
  2025.02.x  | 11  | 26  |  0  | 37  |
  2026.08.x  |  4  |  4  |  0  |  8  |
  2026.11.x  |  3  |  7  |  0  | 10  |
    master   | 27  | 100 |  1  | 128 |

Classification of failures by reason for master
-----------------------------------------------

   host-python-httplib2-0.32.1 | 12
            host-crudini-0.9.6 | 11
                       unknown | 10
       host-python-uswid-0.6.0 | 4 
             host-libbpf-1.6.2 | 3 
       host-python-pyusb-1.3.1 | 3 
                    lua-ev-1.5 | 3 
                  chawan-0.5.2 | 2 
                 crudini-0.9.6 | 2 
               libglib2-2.90.2 | 2 
                 rtl_433-25.12 | 2 
                safeclib-3.9.1 | 2 
                    sbctl-0.18 | 2 
                     acl-2.4.0 | 1 
                  bcusdk-0.0.5 | 1 
         cloudflared-2026.10.4 | 1 
              e2fsprogs-1.47.4 | 1 
        edk2-edk2-stable202608 | 1 
                    emlog-0.70 | 1 
                    ffmpeg-9.1 | 1 
                      fio-3.42 | 1 
hare-dbus-e9a89f8bc5ce783fa... | 1 
           host-cryptopp-8.9.0 | 1 
host-google-breakpad-f49c2f... | 1 
    host-mender-artifact-4.4.2 | 1 
     host-python-distlib-0.4.5 | 1 
             host-rust-1.100.1 | 1 
                host-tcl-9.0.3 | 1 
                   iotools-1.8 | 1 
                 lcdproc-0.5.9 | 1 
                  libbpf-1.6.2 | 1 
                libkcapi-1.5.1 | 1 
                    libopenssl | 1 
                linux-5.10.276 | 1 
                   linux-7.3.9 | 1 
               linux-pam-1.7.4 | 1 
                moarvm-2024.12 | 1 
           oath-toolkit-2.6.14 | 1 
                 openmpi-4.1.8 | 1 
             parsec-tool-0.7.0 | 1 
                  pdmenu-1.3.6 | 1 
                   perl-5.44.0 | 1 
        python-asttokens-3.0.2 | 1 
    python-async-timeout-5.0.1 | 1 
        python-automat-25.4.16 | 1 
python-grpcio-reflection-1.... | 1 
python-remi-2022.7.27-37-g1... | 1 
            qpid-proton-0.40.0 | 1 
raw2rgbpnm-f28b903ca63b4c22... | 1 
rtmpdump-6f6bb1353fc84f4cc3... | 1 
        s6-linux-utils-2.6.2.1 | 1 
     s6-portable-utils-2.3.0.4 | 1 
             sema-linux-v4.4.5 | 1 
               valgrind-3.27.1 | 1 
                 xenomai-3.2.5 | 1 
                  xxhash-0.8.4 | 1 


Detail of failures for master
-----------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
    arm      |           acl-2.4.0            | NOK | https://autobuild.buildroot.org/results/14392717e2d61c0db5e486adba2620014fe4f169 |     
    i686     |          bcusdk-0.0.5          | NOK | https://autobuild.buildroot.org/results/4de14135a7f30966b2e3c1afd474def1403f178d |     
   mips64    |          chawan-0.5.2          | NOK | https://autobuild.buildroot.org/results/fcad930bcfd512d44496f923d768419605bc5f24 |     
  mips64el   |          chawan-0.5.2          | NOK | https://autobuild.buildroot.org/results/beb07720cc4493350eee0032710edbcc121a95be |     
   x86_64    |     cloudflared-2026.10.4      | NOK | https://autobuild.buildroot.org/results/7970bdae546edb3d6b41a10ce126b97cf3053e48 |     
    i686     |         crudini-0.9.6          | NOK | https://autobuild.buildroot.org/results/6eb5d0f6ef5be2db04f2bdeab59de4d546a5cf8e |     
   x86_64    |         crudini-0.9.6          | NOK | https://autobuild.buildroot.org/results/2063116d6dd607329bc5052e14e4989b7740dbd5 |     
  mips64el   |        e2fsprogs-1.47.4        | NOK | https://autobuild.buildroot.org/results/2c14abd9fb9bf7969791b71117ffdbb1ecf9ae6e | ORPH
   x86_64    |     edk2-edk2-stable202608     | NOK | https://autobuild.buildroot.org/results/610da38a3e0862907c31604bafd62ff82802f68f |     
   x86_64    |           emlog-0.70           | NOK | https://autobuild.buildroot.org/results/400a23e7c9fc012a60355aa0b65f86f0a6cd975b |     
powerpc64le  |           ffmpeg-9.1           | NOK | https://autobuild.buildroot.org/results/72f21188aa78858c9a0bc3bf28c6eb77fd1f1355 |     
    i686     |            fio-3.42            | NOK | https://autobuild.buildroot.org/results/f8ccb70c47e871964af4d7ecfae686efd1d5eb12 |     
  aarch64    | hare-dbus-e9a89f8bc5ce783fa... | NOK | https://autobuild.buildroot.org/results/0285a61a8060fd06c33a0a7749a6916a083b6a95 |     
  mips64el   |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/708b255fc8c82bf5bcfc3986ccc1f1d283338fdb |     
   mipsel    |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/c6ab03ec50eab449d7ec2644a6cc353010ff4119 |     
  mips64el   |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/a4655d624d32bff5aaacaaa56e35e3a6f605c351 |     
    i686     |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/264f1c5eb1833d05d0ed62e9f466e1cac463e8b5 |     
powerpc64le  |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/9e03bff6f527b1658c498f09892da7c39d9c3b3f |     
   x86_64    |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/89b207339793f589e97e223da7e45931b2707577 |     
powerpc64le  |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/48bef0730a5835be41e61825978b75f2a27ec555 |     
  aarch64    |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/3f678524f5fa3877ca192d0e7674573bef9c3466 |     
   x86_64    |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/05107c2ae6dcc9be00a226b428e126a247e5016a |     
  mips64el   |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/9a3ade5c6b7520dbf95af777e5631fe62f2465bd |     
    i686     |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/f5ac0efea013644d7346201ad109c7e3fe25c96f |     
    arm      |      host-cryptopp-8.9.0       | NOK | https://autobuild.buildroot.org/results/036061a398356494b502a6ac177eba8a5a403087 |     
    arm      | host-google-breakpad-f49c2f... | NOK | https://autobuild.buildroot.org/results/6a16a3db4baf3e6b20f8c8b3ad414fa3f906a411 |     
  mips64el   |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/2785bea73a8a98db64c443708214b5687f742d6a |     
    arm      |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/c38f3fa4a1badf00e90c1d4a278f12addbb8bd70 |     
    arm      |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/b016d88894a7a6b83b093ca11238dd8e875e5f57 |     
  mips64el   |   host-mender-artifact-4.4.2   | NOK | https://autobuild.buildroot.org/results/d513f7f5312fe9b31b98bd3f2c6c6c381b229b4e |     
  aarch64    |   host-python-distlib-0.4.5    | NOK | https://autobuild.buildroot.org/results/9becdbcf2b350b6d57bb696536856010f6e900ba |     
    arc      |  host-python-httplib2-0.32.1   | NOK | https://autobuild.buildroot.org/results/a05a06579af42a642b226a9386a399eb8b852349 |     
powerpc64le  |  host-python-httplib2-0.32.1   | NOK | https://autobuild.buildroot.org/results/7fc4662d7f95b2a931841fd1100fa59bcac376d0 |     
   x86_64    |  host-python-httplib2-0.32.1   | NOK | https://autobuild.buildroot.org/results/1cc51a299c5a0ab506918460acd74d873a91d7c7 |     
  riscv64    |  host-python-httplib2-0.32.1   | NOK | https://autobuild.buildroot.org/results/1b5ea832ecd6628aa8301d6063ac1cff8d6fe572 |     
   x86_64    |  host-python-httplib2-0.32.1   | NOK | https://autobuild.buildroot.org/results/dc79994097ed165fd2ab4a0de8d6aeb3e4be30f1 |     
microblazeel |  host-python-httplib2-0.32.1   | NOK | https://autobuild.buildroot.org/results/6959ce36133e988940d5c0112290645454815bc6 |     
   x86_64    |  host-python-httplib2-0.32.1   | NOK | https://autobuild.buildroot.org/results/fb61908334e2a30aafa374abbca320af2e844d71 |     
    or1k     |  host-python-httplib2-0.32.1   | NOK | https://autobuild.buildroot.org/results/f37197394b82f919097f52613455fdc4397b6db6 |     
    i686     |  host-python-httplib2-0.32.1   | NOK | https://autobuild.buildroot.org/results/cb40dfac96b5eef6233c5fb132b097ceb0ea3129 |     
    arm      |  host-python-httplib2-0.32.1   | NOK | https://autobuild.buildroot.org/results/92b26983d5e9afe22f410aecaebebfccdaeb2417 |     
   x86_64    |  host-python-httplib2-0.32.1   | NOK | https://autobuild.buildroot.org/results/e414fafe5950a58843b53f0d77d3b6ec50208c68 |     
   x86_64    |  host-python-httplib2-0.32.1   | NOK | https://autobuild.buildroot.org/results/a6ea4e6a10b4d92ceb7b49799e38e51abc3bbc5f |     
   s390x     |    host-python-pyusb-1.3.1     | NOK | https://autobuild.buildroot.org/results/f3419faa9c3ad5dfa01298e98ee380cb675cd754 |     
    arm      |    host-python-pyusb-1.3.1     | NOK | https://autobuild.buildroot.org/results/d1cc85516f56f801ae8caf7d31a588a40962775c |     
powerpc64le  |    host-python-pyusb-1.3.1     | NOK | https://autobuild.buildroot.org/results/d1e96404144a0ea5a911a87085d84d4feb02f7e1 |     
    mips     |    host-python-uswid-0.6.0     | NOK | https://autobuild.buildroot.org/results/431525397e189a35ae7a53f299053985dba2961b |     
    i686     |    host-python-uswid-0.6.0     | NOK | https://autobuild.buildroot.org/results/2e0724f06ca28e806013d380727a92598d08729a |     
    i686     |    host-python-uswid-0.6.0     | NOK | https://autobuild.buildroot.org/results/3441a8a5a428701c0663f0958e8a2842bebf52ac |     
   x86_64    |    host-python-uswid-0.6.0     | NOK | https://autobuild.buildroot.org/results/3b39cb1e2688f7f7a726dccff9341c4819a50b2f |     
   x86_64    |       host-rust-1.100.1        | NOK | https://autobuild.buildroot.org/results/2327046d3b6fe1318cfbc8c45171d5c4ab173374 |     
  mips64el   |         host-tcl-9.0.3         | NOK | https://autobuild.buildroot.org/results/8f450c59b7c1fab6bdf42d0e7b01267abf25ce8d | ORPH
powerpc64le  |          iotools-1.8           | NOK | https://autobuild.buildroot.org/results/a45c2831a47656e07ad596ca56b61240e682fc18 |     
    i686     |         lcdproc-0.5.9          | NOK | https://autobuild.buildroot.org/results/385e080d1608724e9bd78f0d7cc02e01c819b218 | ORPH
  aarch64    |          libbpf-1.6.2          | NOK | https://autobuild.buildroot.org/results/bc42237077f2b2a706f205d9f02673b85794c8d1 |     
   x86_64    |        libglib2-2.90.2         | NOK | https://autobuild.buildroot.org/results/a04e8878c7d986201fafbbc42ee54e28ce70a96d |     
   x86_64    |        libglib2-2.90.2         | NOK | https://autobuild.buildroot.org/results/613f4f1883dfe8595d14da8aa9dff3fc767dd42e |     
powerpc64le  |         libkcapi-1.5.1         | NOK | https://autobuild.buildroot.org/results/623dd25e889971e6c3fedf36866ff1bc2fda7914 |     
  mips64el   |           libopenssl           | TIM | https://autobuild.buildroot.org/results/24b19ecf942c720e632cb86a7fdfe40b33f5b96e |     
  aarch64    |         linux-5.10.276         | NOK | https://autobuild.buildroot.org/results/8ca199881f5dee93ade79a15fa0e77ccb6321f03 | ORPH
    i686     |          linux-7.3.9           | NOK | https://autobuild.buildroot.org/results/7b4b37116ae3fb9851cadcc318093e890ffd99d9 | ORPH
powerpc64le  |        linux-pam-1.7.4         | NOK | https://autobuild.buildroot.org/results/f576d61d5b35879fbd726ac74e3b4ff81bd3f621 | ORPH
  riscv64    |           lua-ev-1.5           | NOK | https://autobuild.buildroot.org/results/e3e47e619352a16eefb1f460cd540d4c11d7de7c |     
  aarch64    |           lua-ev-1.5           | NOK | https://autobuild.buildroot.org/results/4ffaca7c2769f5bce8df76c17487c9c9f232c720 |     
    arm      |           lua-ev-1.5           | NOK | https://autobuild.buildroot.org/results/228fd665cb23f7d012fa5e01c096fd6a8da4dc17 |     
  mips64el   |         moarvm-2024.12         | NOK | https://autobuild.buildroot.org/results/63c17ec1acb5c291b3ea0e2c7cdedc699954b27d |     
   x86_64    |      oath-toolkit-2.6.14       | NOK | https://autobuild.buildroot.org/results/6b026317fed2d82276b5eddb9274893d26bd966d |     
 microblaze  |         openmpi-4.1.8          | NOK | https://autobuild.buildroot.org/results/fb0d974548c139e10d185aaff51dadfefa63708b |     
   x86_64    |       parsec-tool-0.7.0        | NOK | https://autobuild.buildroot.org/results/5714a52f79372d2b98543156786f3a47101ca2cd |     
  aarch64    |          pdmenu-1.3.6          | NOK | https://autobuild.buildroot.org/results/d0e68257ad306a71d736b6bff59b0fd7417f3cc4 |     
powerpc64le  |          perl-5.44.0           | NOK | https://autobuild.buildroot.org/results/eaf1556f4d6192551c0ce41555d7f6919dced162 |     
   x86_64    |     python-asttokens-3.0.2     | NOK | https://autobuild.buildroot.org/results/81754c81c595ee4d9568ff6aa41e9a7529ab9157 |     
    i686     |   python-async-timeout-5.0.1   | NOK | https://autobuild.buildroot.org/results/425bbd36b0f77e793043ab62c87aa85b4a310e67 |     
   x86_64    |     python-automat-25.4.16     | NOK | https://autobuild.buildroot.org/results/bd026ab6231292411eaa18681a3a6de4ac25cec0 |     
  aarch64    | python-grpcio-reflection-1.... | NOK | https://autobuild.buildroot.org/results/ef3d419b03b8ef542da5123385cdd04220008ac5 |     
powerpc64le  | python-remi-2022.7.27-37-g1... | NOK | https://autobuild.buildroot.org/results/a9cecc0228a5139f616004dfec6a53d98627f794 |     
    i686     |       qpid-proton-0.40.0       | NOK | https://autobuild.buildroot.org/results/610aed0de910a7a8b5be996609ed575b955b24a9 |     
    i686     | raw2rgbpnm-f28b903ca63b4c22... | NOK | https://autobuild.buildroot.org/results/d6554bfd81eef6a545b712d3381028082dca6e11 |     
powerpc64le  |         rtl_433-25.12          | NOK | https://autobuild.buildroot.org/results/3c0e5cfe2bcb4a2b65befa870ebc04ee7daf8302 |     
  mips64el   |         rtl_433-25.12          | NOK | https://autobuild.buildroot.org/results/cfbdf454bcc0f310bb6683b7011fdefe72d5a7af |     
  aarch64    | rtmpdump-6f6bb1353fc84f4cc3... | NOK | https://autobuild.buildroot.org/results/5b8b46e5ea7dea51b7b9f60d0350184ff33cd155 |     
    i686     |     s6-linux-utils-2.6.2.1     | NOK | https://autobuild.buildroot.org/results/d82e453f2683e07b87f81c52e4ea29f040515eb1 |     
   x86_64    |   s6-portable-utils-2.3.0.4    | NOK | https://autobuild.buildroot.org/results/bbad0af0c5d78570c2099ae9d180468e7fe6dbf0 |     
  mips64el   |         safeclib-3.9.1         | NOK | https://autobuild.buildroot.org/results/de29f16fe9614a26540728456085f48a9e517526 |     
  aarch64    |         safeclib-3.9.1         | NOK | https://autobuild.buildroot.org/results/63a2cd1a402a4de08abd26ba034c592795f67d9e |     
  mips64el   |           sbctl-0.18           | NOK | https://autobuild.buildroot.org/results/de21c6aa02d9c61324247ec88b29ec1595676059 | ORPH
  mips64el   |           sbctl-0.18           | NOK | https://autobuild.buildroot.org/results/ee0c08ef4f5e3f86279eabcae6247917b1241982 | ORPH
    i686     |       sema-linux-v4.4.5        | NOK | https://autobuild.buildroot.org/results/4df5114479c45ecee6f231adaceee00e73d68978 |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/0ee3bc5773abee9e4ebdb9ecc7ae545de63551ea |     
    arm      |            unknown             | NOK | https://autobuild.buildroot.org/results/d3d9448a5d7eb897dc12623ea475b29ca44a7cdc |     
  aarch64    |            unknown             | NOK | https://autobuild.buildroot.org/results/6a7fb0caf477cf10fb24d327adfcc05966997abd |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/88f69eb410772180f93fb387193b7142169352ee |     
    arm      |            unknown             | NOK | https://autobuild.buildroot.org/results/931b65caddf60a581fded3cc66910aa86314f46d |     
  aarch64    |            unknown             | NOK | https://autobuild.buildroot.org/results/e4f8ea1afa39dc1032006303c5ec0921493d6bf5 |     
    i686     |            unknown             | NOK | https://autobuild.buildroot.org/results/3c12c135b8e2f16d93f6b1c79da183bb2b56a255 |     
    arm      |            unknown             | NOK | https://autobuild.buildroot.org/results/6d9b4bdf9dafb81f72310eb451a87d5e30b45986 |     
    i686     |            unknown             | NOK | https://autobuild.buildroot.org/results/f5004253d7aee8cefee126da822867bcdb402017 |     
  mips64el   |            unknown             | NOK | https://autobuild.buildroot.org/results/8989f544d9ad6164903482b22a2e28df64e164bd |     
  mips64el   |        valgrind-3.27.1         | NOK | https://autobuild.buildroot.org/results/9505336328ee65e6e0c106e4298642d849135595 | ORPH
  mips64el   |         xenomai-3.2.5          | NOK | https://autobuild.buildroot.org/results/58ac80e8cef3369b22215a3623c36c8027c9b6f4 |     
  mips64el   |          xxhash-0.8.4          | NOK | https://autobuild.buildroot.org/results/d8a5f5c26efeddd25206a8187b691e64dacaab17 | ORPH


Classification of failures by reason for 2026.11.x
--------------------------------------------------

        edk2-edk2-stable202608 | 1 
               libglib2-2.90.1 | 1 
           libimxvpuapi-0.10.3 | 1 
               linux-pam-1.7.2 | 1 
             parsec-tool-0.7.0 | 1 
python-remi-2022.7.27-37-g1... | 1 
           uboot-tools-2026.07 | 1 


Detail of failures for 2026.11.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
    i686     |     edk2-edk2-stable202608     | NOK | https://autobuild.buildroot.org/results/623bd1ac96e6522b6c193688de97d5b2df44d203 |     
   x86_64    |        libglib2-2.90.1         | NOK | https://autobuild.buildroot.org/results/e576a66eed000b4ad6324a4d047f2c722571a511 |     
    arm      |      libimxvpuapi-0.10.3       | NOK | https://autobuild.buildroot.org/results/56270be956b84b72c438d6f5a4b61b114bc9a8ae |     
   x86_64    |        linux-pam-1.7.2         | NOK | https://autobuild.buildroot.org/results/9cd18bd6b823dbaf6e12b2a241723e480b9084ed | ORPH
powerpc64le  |       parsec-tool-0.7.0        | NOK | https://autobuild.buildroot.org/results/133f6571f3f794c31dccbc698eaf687899ec5614 |     
powerpc64le  | python-remi-2022.7.27-37-g1... | NOK | https://autobuild.buildroot.org/results/71e358d5104de0f9dbc3d9e67401493955e7cc1b |     
  mips64el   |      uboot-tools-2026.07       | NOK | https://autobuild.buildroot.org/results/3fc40ac257f687bef43345e8fff7add08f1bdd0f | ORPH


Classification of failures by reason for 2026.08.x
--------------------------------------------------

            gdk-pixbuf-2.42.12 | 1 
hare-dbus-e9a89f8bc5ce783fa... | 1 
                    lua-ev-1.5 | 1 
           virglrenderer-1.3.0 | 1 


Detail of failures for 2026.08.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
    i686     |       gdk-pixbuf-2.42.12       | NOK | https://autobuild.buildroot.org/results/d02d61cc77f52e72308a889a1dd6e6792d527117 | ORPH
  aarch64    | hare-dbus-e9a89f8bc5ce783fa... | NOK | https://autobuild.buildroot.org/results/ac80ea56899616c9ed736b898c2d09f11ac089a8 |     
 microblaze  |           lua-ev-1.5           | NOK | https://autobuild.buildroot.org/results/14dacf7c012600c95578a3d0f5536bc465a16b1c |     
 microblaze  |      virglrenderer-1.3.0       | NOK | https://autobuild.buildroot.org/results/0761deebc42f684a9bf68e4dc55c360a4bab5915 |     


Classification of failures by reason for 2025.02.x
--------------------------------------------------

 host-softether-4.30-9700-beta | 3 
                       unknown | 3 
        ltp-testsuite-20250130 | 2 
                    ccid-1.5.2 | 1 
                 cmake-3.31.12 | 1 
                  delve-1.22.1 | 1 
                flannel-0.26.0 | 1 
                freerdp-2.11.8 | 1 
                 fwts-25.03.00 | 1 
              host-rust-1.82.0 | 1 
                 libgee-0.20.6 | 1 
     linux-5.10.246-cip66-rt29 | 1 
                linux-6.12.119 | 1 
                     nvme-1.12 | 1 
           oath-toolkit-2.6.12 | 1 
package/linux-headers/linux... | 1 
             parsec-tool-0.7.0 | 1 
                   perl-5.40.5 | 1 
rtl8189fs-94cc959d56c1425fb... | 1 
rtl8723ds-52e593e8c889b68ba... | 1 
              tinyproxy-1.11.2 | 1 


Detail of failures for 2025.02.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
   arceb     |           ccid-1.5.2           | NOK | https://autobuild.buildroot.org/results/04a9b6afa763996ac50ae425bc47f76b8f8ef1b6 | ORPH
    arm      |         cmake-3.31.12          | NOK | https://autobuild.buildroot.org/results/9d6dde2ac8334236481145e014ee22b3d555dec0 |     
   x86_64    |          delve-1.22.1          | NOK | https://autobuild.buildroot.org/results/73f41673884f0b40921fb14807a1d713c5762d6a |     
    i686     |         flannel-0.26.0         | NOK | https://autobuild.buildroot.org/results/3e2ae5c53ca0420792806b974961e43164c68bbd |     
    arm      |         freerdp-2.11.8         | NOK | https://autobuild.buildroot.org/results/5bc144ae27be32936dbfe67eae09f712ec226709 | ORPH
  aarch64    |         fwts-25.03.00          | NOK | https://autobuild.buildroot.org/results/27a1496c697891e10399e8e8a7c5b67c6f929365 | ORPH
   x86_64    |        host-rust-1.82.0        | NOK | https://autobuild.buildroot.org/results/626f6faa497e589a30b3a7452314adea264287eb |     
    i686     | host-softether-4.30-9700-beta  | NOK | https://autobuild.buildroot.org/results/6ac996e2534c9b0e07579e0398281fa74d798639 |     
    arm      | host-softether-4.30-9700-beta  | NOK | https://autobuild.buildroot.org/results/a04610bf5f46d01e4c82b539fa543bb57282cebe |     
powerpc64le  | host-softether-4.30-9700-beta  | NOK | https://autobuild.buildroot.org/results/9bba9f4b9faf22f677dea9cfba1136b338839abd |     
powerpc64le  |         libgee-0.20.6          | NOK | https://autobuild.buildroot.org/results/cf7cd8fb07994c8d1336f67b8da3e36e3e8a17ea |     
    arm      |   linux-5.10.246-cip66-rt29    | NOK | https://autobuild.buildroot.org/results/eac65cf7621eef7a72de844aebc0ce56dd9e3109 | ORPH
   x86_64    |         linux-6.12.119         | NOK | https://autobuild.buildroot.org/results/446b6d337f30c0d47ff93058573bd9c42741f8e2 | ORPH
  mips64el   |     ltp-testsuite-20250130     | NOK | https://autobuild.buildroot.org/results/b621290af7bc42191ddb5ff095c54947c5813b8e |     
  mips64el   |     ltp-testsuite-20250130     | NOK | https://autobuild.buildroot.org/results/44b25c486e3fe8115a1901f9d583077d3c6d63df |     
powerpc64le  |           nvme-1.12            | NOK | https://autobuild.buildroot.org/results/b3b4ac24c0933e7a7484c9f03f841f2177c207d4 | ORPH
    arm      |      oath-toolkit-2.6.12       | NOK | https://autobuild.buildroot.org/results/4a1c9f82fcd763eb8ab8bd750721b41a9ad8c226 |     
   arceb     | package/linux-headers/linux... | NOK | https://autobuild.buildroot.org/results/9a48487328b6dba1b3caf38654edc5ea4a9e5a7c |     
powerpc64le  |       parsec-tool-0.7.0        | NOK | https://autobuild.buildroot.org/results/af2f4c3643e4439b0b66ef2a152ab7791d4729ef |     
   arceb     |          perl-5.40.5           | NOK | https://autobuild.buildroot.org/results/096ecb174f39192fbf081e212a3c4c136c06625e |     
   mips64    | rtl8189fs-94cc959d56c1425fb... | NOK | https://autobuild.buildroot.org/results/9b575df73be15405cb57a31ebe46fe7ef78ab6bd |     
  aarch64    | rtl8723ds-52e593e8c889b68ba... | NOK | https://autobuild.buildroot.org/results/614db012993a3e9a682bd918fcbe63614fc8dfe1 |     
  mips64el   |        tinyproxy-1.11.2        | NOK | https://autobuild.buildroot.org/results/0d71947c20c061eb53aaee04ac8ef62bd92aed44 | ORPH
  aarch64    |            unknown             | NOK | https://autobuild.buildroot.org/results/ac84ec9561f43ea90b9efb6c834e952b6b7223a8 |     
   arceb     |            unknown             | NOK | https://autobuild.buildroot.org/results/e0fba4bf300ef5fa514d7fb96f1068c8b56ebd3c |     
  sparc64    |            unknown             | NOK | https://autobuild.buildroot.org/results/8a64a1bdfaa72cccc4fd50068bace902005aab56 |     



-- 
https://autobuild.buildroot.org
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
